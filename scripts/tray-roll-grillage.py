#!/usr/bin/env python3
"""Grillage estimate of a tray's roll stiffness (ADR-0034, ADR-0036).

The tray box of 9 mm birch plywood (floor, side, back and front walls) is
modelled as grids of beams: each plate strip carries its out-of-plane
bending, its in-plane bending and its torsion (Hambly's plate analogy, the
torsion constant b t^3 / 6), and crossed bars in each cell carry the plate's
in-plane shear. Each lug's short leg is a rigid patch of the side wall. The
steel top frame (flat bar 20 x 4) is a line of beams on the walls' top
edges, its back corners rigid (the corner plates), held to the walls by
screws at their places. The box's screwed joints are either rigid, hinged,
or slipping: the panels' edges tied in translation by the screws' slip
modulus, spread along the joint at the screws' pitch. The tray hangs from
its four lug patches; each lug's root moment is applied there, with the
design load spread on the floor.

It prints the roll stiffness at the front lug root (the root moment over
the patch's turn) for the cases of docs/02-design/top-transfer-stiffness.md,
section 9, and the loads on the frame's corners and screws and on the box's
screws, which cad/lib/parameters.scad carries as estimates.

The inputs come from cad/lib/parameters.scad and kinematics.scad: the
script runs OpenSCAD on scripts/tray-roll-grillage-inputs.scad and reads
its echo, so the two cannot drift apart. The plywood's shear modulus and
the screws' slip modulus are estimates (parameters.scad).

It prints, besides the cases: a check of the method on a simply supported
square plate against Kirchhoff's plate, the result at a finer mesh, and
the result with a higher shear modulus.

Run in the devcontainer (Python 3 with numpy and scipy from Debian, and
OpenSCAD, ADR-0038), from the repository root:
  python3 scripts/tray-roll-grillage.py
"""
import json, os, subprocess, sys, tempfile
import numpy as np, scipy.sparse as sp, scipy.sparse.linalg as spl

def read_inputs():
    scad = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tray-roll-grillage-inputs.scad')
    with tempfile.TemporaryDirectory() as d:
        out = os.path.join(d, 'inputs.echo')
        r = subprocess.run(['openscad', '--hardwarnings', '-o', out, scad], capture_output=True, text=True)
        if r.returncode != 0: sys.exit('OpenSCAD failed on ' + scad + ':\n' + r.stderr)
        vals = {}
        for line in open(out):
            if line.startswith('ECHO: "GRILLAGE"'):
                name, value = line[len('ECHO: "GRILLAGE", '):].split(', ', 1)
                vals[name.strip('"')] = json.loads(value)
    return vals

P = read_inputs()
E, G, t = P['plywood_modulus'], P['plywood_shear_modulus'], P['tray_wall']   # birch plywood, N/mm2, mm
Es, Gs = P['steel_modulus'], P['steel_modulus'] / 2.6
D, W, H = P['tray_depth'], P['tray_outer_width'], P['tray_height']
fw = P['front_wall_height']
sfx = P['side_full_x']                       # the side wall's full height, where the side bars begin
lugs = [tuple(l) for l in P['lugs']]         # depth and height of each lug's underside
LUG_HALF = P['lug_length'] / 2               # the lug's short leg, along the depth from its middle
LUG_DOWN, LUG_UP = P['lug_leg_below'], P['lug_thickness']   # the short leg's patch: below and above the lug's underside
BOSSES = P['wall_bosses']                    # plywood kept above the lug slots, [[x, z], [dx, dz]]
REST_FRONT = tuple(P['rest_front'])          # root moments at rest, the load against the front, N mm
REST_MIDDLE = tuple(P['rest_middle'])        # the load in the middle
TOP_TRANSFER = tuple(P['top_transfer'])      # at the top transfer
CONTENTS = P['contents']                     # the design load, N
FRONT_X = 2 * P['load_cog_front']            # the contents of the front cases lie in front of this
FRAME_SCREWS = {'side': P['frame_side_screw_x'], 'back': P['frame_back_screw_y']}
BAR = tuple(P['top_frame_bar'])
PITCH = P['box_screw_pitch']                 # the box screws' pitch along a joint
KSER = P['wood_screw_slip']                  # slip modulus of one box screw, low and high, N/mm

def wall_top(x):
    if x >= sfx: return H
    h = fw + (H - fw) * max(0, x - t) / (sfx - t)
    for (o, sz) in BOSSES:
        if o[0] <= x <= o[0] + sz[0]: h = max(h, o[1] + sz[1])
    return min(H, h)

def grid(a, b, step, keep=()):
    n = max(2, int(round((b - a) / step)) + 1)
    g = set(np.round(np.linspace(a, b, n), 3)) | set(round(k, 3) for k in keep if a <= k <= b)
    return sorted(g)

def build(frame='none', step=12., bar=BAR, ends=True, fix=None, corners='rigid'):
    xm0, xm1 = t / 2, D - t / 2
    ym0, ym1 = t / 2, W - t / 2
    zf = t / 2
    keyx = [l[0] + d for l in lugs for d in (-LUG_HALF, 0., LUG_HALF)] + [sfx]
    X = grid(xm0, xm1, step, keyx)
    Y = grid(ym0, ym1, step)
    keyz = [z for l in lugs for z in (l[1] - LUG_DOWN, l[1], l[1] + LUG_UP)] + [fw]
    Z = grid(zf, H - 2, step, keyz)
    nodes = {}; coords = []
    pans = []
    def nid(p, pan):
        p = tuple(round(v, 3) for v in p)
        if (p, pan) not in nodes:
            nodes[p, pan] = len(coords); coords.append(p); pans.append(pan)
        return nodes[p, pan]
    els = []   # (i, j, A, Iy, Iz, J, Emod, Gmod, ref)
    def plate_strip(i, j, s, normal, ref_inplane):
        # beam in a plate: out-of-plane bending (about the in-plane perpendicular), in-plane bending, torsion
        els.append((i, j, s * t, s * t ** 3 / 12, t * s ** 3 / 12, s * t ** 3 / 6, E, G, normal))
    def diag(i, j, a, b):
        d = np.hypot(a, b); Ad = G * t * d ** 3 / (2 * E * a * b)
        els.append((i, j, Ad, 0, 0, 0, E, G, None))
    def panel(pts_fn, U, V, normal, valid, pan):
        # pts_fn(u, v) -> xyz; U, V grids; valid(u,v)
        idx = {}
        for a, u in enumerate(U):
            for b, v in enumerate(V):
                if valid(u, v): idx[a, b] = nid(pts_fn(u, v), pan)
        for (a, b), i in idx.items():
            if (a + 1, b) in idx:
                sv = ((V[b + 1] if b + 1 < len(V) else V[b]) - (V[b - 1] if b > 0 else V[b])) / 2
                plate_strip(i, idx[a + 1, b], sv, normal, None)
            if (a, b + 1) in idx:
                su = ((U[a + 1] if a + 1 < len(U) else U[a]) - (U[a - 1] if a > 0 else U[a])) / 2
                plate_strip(i, idx[a, b + 1], su, normal, None)
            if (a + 1, b) in idx and (a, b + 1) in idx and (a + 1, b + 1) in idx:
                du, dv = U[a + 1] - U[a], V[b + 1] - V[b]
                diag(i, idx[a + 1, b + 1], du, dv); diag(idx[a + 1, b], idx[a, b + 1], du, dv)
        return idx
    top_cut = 4. if frame != 'none' else 0.
    def side_top(x):
        h = wall_top(x)
        if frame in ('full', 'slope') and x >= sfx: h -= top_cut
        if frame == 'slope' and x < sfx: h -= top_cut
        return h
    # floor (normal z)
    panel(lambda u, v: (u, v, zf), X, Y, (0, 0, 1), lambda u, v: True, 'F')
    # side walls (normal y)
    for yw in (ym0, ym1):
        panel(lambda u, v, yw=yw: (u, yw, v), X, Z, (0, 1, 0), lambda u, v: v <= side_top(u) + 1e-6, 'S%d' % (yw > W / 2))
    # back wall (normal x)
    bh = H - top_cut
    if ends and ends != 'front': panel(lambda u, v: (xm1, u, v), Y, Z, (1, 0, 0), lambda u, v: v <= bh + 1e-6, 'B')
    # front wall
    if ends and ends != 'back': panel(lambda u, v: (xm0, u, v), Y, Z, (1, 0, 0), lambda u, v: v <= fw + 1e-6, 'N')
    # top frame bars on the wall tops (nodes at the top-most wall node of each column)
    bw, bt = bar
    A, Iv, Ih = bw * bt, bw * bt ** 3 / 12, bt * bw ** 3 / 12
    Jb = bw * bt ** 3 / 3 * (1 - 0.63 * bt / bw)
    def topnode_side(x, yw):
        zs = [z for z in Z if z <= side_top(x) + 1e-6]
        return nodes[tuple(round(v, 3) for v in (x, yw, zs[-1])), 'S%d' % (yw > W / 2)]
    bars = []; corner_ties = []; screw_ties = []
    if frame in ('full', 'slope'):
        zb = [z for z in Z if z <= bh + 1e-6][-1]
        def sb(x, yw):   # side bar node
            w = topnode_side(x, yw)
            return w if fix is None else nid(coords[w], 'BAR%d' % (yw > W / 2))
        def bb(y):
            w = nodes[(round(xm1, 3), round(y, 3), zb), 'B']
            return w if fix is None else nid(coords[w], 'BARB')
        for yw in (ym0, ym1):
            xs = [x for x in X if (x >= sfx or frame == 'slope')]
            for a in range(len(xs) - 1):
                bars.append((sb(xs[a], yw), sb(xs[a + 1], yw)))
            corner_ties.append((sb(X[-1], yw), bb(yw)))
        for a in range(len(Y) - 1):
            bars.append((bb(Y[a]), bb(Y[a + 1])))
        if fix is not None:
            for yw in (ym0, ym1):
                for xf in fix['side']:
                    x = min(X, key=lambda q: abs(q - xf)); screw_ties.append((sb(x, yw), topnode_side(x, yw)))
            for yf in fix['back']:
                y = min(Y, key=lambda q: abs(q - yf)); screw_ties.append((bb(y), nodes[(round(xm1, 3), round(y, 3), zb), 'B']))
    for i, j in bars:
        d = np.array(coords[j]) - np.array(coords[i])
        # local axes: bar lies flat: wide dimension horizontal
        els.append((i, j, A, Iv, Ih, Jb, Es, Gs, (0, 0, 1)))
    # lug patches: each lug's short leg, rigid steel, on its side wall
    patches = []
    for yw in (ym0, ym1):
        for (lx, lz) in lugs:
            pn = [nodes[p, pa] for (p, pa) in nodes if pa == 'S%d' % (yw > W / 2) and lx - LUG_HALF - 0.01 <= p[0] <= lx + LUG_HALF + 0.01
                  and lz - LUG_DOWN - 1e-6 <= p[2] <= lz + LUG_UP + 1e-6]
            patches.append((yw, lx, lz, pn))
    bypos = {}
    for (p, pa), i in nodes.items():
        if not pa.startswith('BAR'): bypos.setdefault(p, []).append(i)
    ties = [(l[a], l[b]) for l in bypos.values() for a in range(len(l)) for b in range(a + 1, len(l))]
    ties = [(i, j, 'joint') for (i, j) in ties] + [(i, j, 'rigid' if corners == 'rigid' else 'joint') for (i, j) in corner_ties] + [(i, j, 'screw') for (i, j) in screw_ties]
    return np.array(coords), els, patches, ties, step, pans

def beam_k(xi, xj, A, Iy, Iz, J, Em, Gm, ref):
    d = xj - xi; L = np.linalg.norm(d); ex = d / L
    if Iy == 0:   # truss
        k = Em * A / L
        K = np.zeros((12, 12)); kk = k * np.outer(ex, ex)
        K[:3, :3] = kk; K[6:9, 6:9] = kk; K[:3, 6:9] = -kk; K[6:9, :3] = -kk
        return K
    # Iy: bending about local y with deflection along local z = the "normal" direction (out of plane)
    nrm = np.array(ref, float)
    ez = nrm - np.dot(nrm, ex) * ex
    if np.linalg.norm(ez) < 1e-9: ez = np.array([0, 0, 1.]) if abs(ex[2]) < 0.9 else np.array([1., 0, 0])
    ez /= np.linalg.norm(ez); ey = np.cross(ez, ex)
    # bending deflecting along ez (out of plane) uses I about ey: Iy (plate t^3)
    # bending deflecting along ey (in plane) uses I about ez: Iz
    k = np.zeros((12, 12))
    EA = Em * A / L; GJ = Gm * J / L
    k[0, 0] = k[6, 6] = EA; k[0, 6] = k[6, 0] = -EA
    k[3, 3] = k[9, 9] = GJ; k[3, 9] = k[9, 3] = -GJ
    def bend(I, v, r, sgn):
        EI = Em * I
        a, b, c = 12 * EI / L ** 3, 6 * EI / L ** 2, EI / L
        idx = [v, r, v + 6, r + 6]
        m = np.array([[a, sgn * b, -a, sgn * b], [sgn * b, 4 * c, -sgn * b, 2 * c], [-a, -sgn * b, a, -sgn * b], [sgn * b, 2 * c, -sgn * b, 4 * c]])
        for p in range(4):
            for q in range(4): k[idx[p], idx[q]] += m[p, q]
    bend(Iz, 1, 5, +1)    # deflection along local y, rotation about local z
    bend(Iy, 2, 4, -1)    # deflection along local z, rotation about local y
    R = np.array([ex, ey, ez]); T = np.zeros((12, 12))
    for b in range(4): T[3 * b:3 * b + 3, 3 * b:3 * b + 3] = R
    return T.T @ k @ T

def solve(frame='none', step=12., moments=REST_FRONT, contents=CONTENTS, front=True, joints='rigid', kser=KSER[1], screw_pitch=PITCH, **kw):
    X, els, patches, ties, stp, pans = build(frame, step, **kw)
    n = len(X); ndof = 6 * n
    rows, cols, vals = [], [], []
    for (i, j, A, Iy, Iz, J, Em, Gm, ref) in els:
        K = beam_k(X[i], X[j], A, Iy, Iz, J, Em, Gm, ref)
        idx = np.r_[6 * i:6 * i + 6, 6 * j:6 * j + 6]
        rows.append(np.repeat(idx, 12)); cols.append(np.tile(idx, 12)); vals.append(K.ravel())
    F = np.zeros(ndof); masters = []
    for (yw, lx, lz, pn) in patches:
        c = np.array([lx, yw, lz]); m = min(pn, key=lambda q: np.linalg.norm(X[q] - c)); masters.append((yw, lx, m))
        for q in pn:
            if q == m: continue
            K = beam_k(X[m], X[q], 1e4, 1e6, 1e6, 1e6, Es, Gs, (0, 1, 0))
            idx = np.r_[6 * m:6 * m + 6, 6 * q:6 * q + 6]
            rows.append(np.repeat(idx, 12)); cols.append(np.tile(idx, 12)); vals.append(K.ravel())
    for (i, j, kind) in ties:
        jj = joints if kind == 'joint' else ('rigid' if kind == 'rigid' else 'screw')
        kt = {'rigid': 1e8, 'hinge': 1e8, 'slip': kser * stp / screw_pitch, 'screw': kser}[jj]
        kr = 1e10 if jj == 'rigid' else 0.
        for a in range(6):
            kk = kt if a < 3 else kr
            if kk == 0: continue
            rows.append(np.array([6*i+a, 6*j+a, 6*i+a, 6*j+a])); cols.append(np.array([6*i+a, 6*j+a, 6*j+a, 6*i+a])); vals.append(np.array([kk, kk, -kk, -kk]))
    K = sp.coo_matrix((np.concatenate(vals), (np.concatenate(rows), np.concatenate(cols))), shape=(ndof, ndof)).tocsc()
    for (yw, lx, m) in masters:
        Mv = moments[0] if lx < 100 else moments[1]
        F[6 * m + 3] += -Mv if yw < W / 2 else Mv
    if contents:
        fl = [q for q in range(n) if pans[q] == 'F' and (X[q][0] <= FRONT_X or not front)]
        for q in fl: F[6 * q + 2] -= contents / len(fl)
    fixed = []
    for (yw, lx, m) in masters:
        fixed.append(6 * m + 2)
    left = [mm for mm in masters if mm[0] < W / 2]
    fixed += [6 * left[0][2] + 0, 6 * left[1][2] + 0, 6 * left[0][2] + 1]
    # isolated rotational dofs of truss-only nodes: add tiny stiffness
    K = K + sp.identity(ndof) * 1e-3
    free = np.setdiff1d(np.arange(ndof), fixed)
    u = np.zeros(ndof)
    u[free] = spl.spsolve(K[free][:, free], F[free])
    out = {}
    for (yw, lx, m) in masters:
        out[(round(yw), lx)] = u[6 * m + 3]
    thf = abs(out[(round(t / 2), 56.)])
    out['corner'] = []
    out['joint_max'] = 0.
    for (i, j, kind) in ties:
        d = u[6 * i:6 * i + 6] - u[6 * j:6 * j + 6]
        if kind == 'rigid':
            out['corner'].append((1e8 * d[:3], 1e10 * d[3:]))
        elif kind == 'screw':
            out.setdefault('screw', []).append(kser * np.linalg.norm(d[:3]))
        elif joints == 'slip':
            # one screw's load: the slip times its modulus, split along the screw's axis (the
            # normal of the face part: a side wall's, else the front or back wall's) and across it
            ax = 1 if 'S' in (pans[i][0], pans[j][0]) else 0
            f = kser * d[:3]
            out['joint_max'] = max(out['joint_max'], np.linalg.norm(f))
            out['joint_axial'] = max(out.get('joint_axial', 0.), abs(f[ax]))
            out['joint_lateral'] = max(out.get('joint_lateral', 0.), np.linalg.norm(np.delete(f, ax)))
    return moments[0] / thf, out, n

def plate_check(n=25, a=300., load=100.):
    """Simply supported square plate under a central load, as a grillage of
    plate strips (no shear bars: the check is of the bending and twisting
    strips), against Kirchhoff's isotropic plate with nu = 0, so with the
    strips' shear modulus at E / 2 (Timoshenko and Woinowsky-Krieger, Theory
    of plates and shells, table 23: w = 0.0116 P a^2 / D)."""
    Gi = E / 2
    h = a / (n - 1); idx = lambda i, j: i * n + j
    X = np.array([(i * h, j * h, 0.) for i in range(n) for j in range(n)])
    rows, cols, vals = [], [], []
    for i in range(n):
        for j in range(n):
            for (di, dj) in [(1, 0), (0, 1)]:
                if i + di < n and j + dj < n:
                    edge = (di == 1 and j in (0, n - 1)) or (dj == 1 and i in (0, n - 1))
                    sw = h / 2 if edge else h
                    K = beam_k(X[idx(i, j)], X[idx(i + di, j + dj)], sw * t, sw * t ** 3 / 12, t * sw ** 3 / 12, sw * t ** 3 / 6, E, Gi, (0, 0, 1))
                    ix = np.r_[6 * idx(i, j):6 * idx(i, j) + 6, 6 * idx(i + di, j + dj):6 * idx(i + di, j + dj) + 6]
                    rows.append(np.repeat(ix, 12)); cols.append(np.tile(ix, 12)); vals.append(K.ravel())
    N = 6 * n * n
    K = sp.coo_matrix((np.concatenate(vals), (np.concatenate(rows), np.concatenate(cols))), shape=(N, N)).tocsc() + sp.identity(N) * 1e-6
    F = np.zeros(N); c = idx(n // 2, n // 2); F[6 * c + 2] = -load
    fixed = set()
    for i in range(n):
        for j in range(n):
            q = idx(i, j); fixed |= {6 * q, 6 * q + 1, 6 * q + 5}
            if i in (0, n - 1) or j in (0, n - 1): fixed.add(6 * q + 2)
    free = np.setdiff1d(np.arange(N), sorted(fixed)); u = np.zeros(N)
    u[free] = spl.spsolve(K[free][:, free], F[free])
    return -u[6 * c + 2], 0.0116 * load * a ** 2 / (E * t ** 3 / 12)

def e6(k): return f"{k / 1e6:.2f}e6"

if __name__ == '__main__':
    lo, hi = KSER
    w, wk = plate_check()
    print(f"Check of the method: square plate, central load: grillage {w:.3f} mm, Kirchhoff (nu = 0) {wk:.3f} mm, ratio {w / wk:.2f}")
    print("Roll stiffness at the front lug root, N mm/rad (at rest, the load against the front)")
    print(f"  bare box, joints rigid, without the front and back walls (the plane frame's case): {e6(solve('none', ends=False)[0])}")
    print(f"  bare box, joints rigid, the back wall only: {e6(solve('none', ends='back')[0])}")
    for j in ['rigid', 'hinge']:
        print(f"  bare box, joints {j}: {e6(solve('none', joints=j)[0])}")
    for ks in KSER:
        k0 = solve('none', joints='slip', kser=ks)[0]
        k1 = solve('full', joints='slip', kser=ks, fix=FRAME_SCREWS)[0]
        k2 = solve('full', joints='slip', kser=ks, fix=FRAME_SCREWS, corners='joint')[0]
        print(f"  box screws slipping at {ks:.0f} N/mm each, every {PITCH:.0f} mm: bare {e6(k0)}; with the top frame, corners rigid {e6(k1)}, "
              f"corners as free as the box's joints {e6(k2)}")
    print(f"  mesh of 8 mm instead of 12, screws at {lo:.0f} N/mm: bare {e6(solve('none', joints='slip', kser=lo, step=8.)[0])}, "
          f"framed {e6(solve('full', joints='slip', kser=lo, fix=FRAME_SCREWS, step=8.)[0])}")
    G0 = G; G = 620.
    print(f"  shear modulus 620 N/mm2 instead of {G0:.0f}, screws at {lo:.0f} N/mm: bare {e6(solve('none', joints='slip', kser=lo)[0])}, "
          f"framed {e6(solve('full', joints='slip', kser=lo, fix=FRAME_SCREWS)[0])}")
    G = G0
    print("Loads, the frame on its screws, its corners rigid, the box screws slipping")
    for ks in KSER:
        for name, mom, fr in [('at rest, load at the front', REST_FRONT, True), ('at rest, load in the middle', REST_MIDDLE, False), ('top transfer', TOP_TRANSFER, True)]:
            k, o, n = solve('full', joints='slip', kser=ks, fix=FRAME_SCREWS, moments=mom, front=fr)
            mz = max(abs(m[2]) for f, m in o['corner']); fy = max(abs(f[1]) for f, m in o['corner'])
            print(f"  {ks:.0f} N/mm, {name}: corner moment {mz:.0f} N mm, corner force {fy:.0f} N, frame screw {max(o['screw']):.1f} N, "
                  f"box screw {o['joint_max']:.1f} N (along its axis up to {o['joint_axial']:.1f} N, across up to {o['joint_lateral']:.1f} N)")
