#!/usr/bin/env python3
"""Turn a coloured 3MF export of OpenSCAD into one self-contained HTML page
that shows it in 3D (WebGL 2, no library, no network): drag to turn, wheel or
pinch to zoom, shift-drag or right-drag to pan; a legend names each kind of
part, and a box hides the see-through ones (the carcass, the fronts and the
shaft plates), both read from the model's LEGEND rows.

The mesh is stored in the page gzip-compressed and base64-encoded: positions
quantised to 16 bits over the model's box (about 0.03 mm for a 2 m box), and
triangle indices grouped by colour.

Usage: python3 -I scripts/cabinet-3d-viewer.py <model.3mf> <out.html> <legend.txt> [title]
legend.txt: one row per kind of part, "colours|alpha|part or see|label", the
colours "#rrggbb" joined by ";" (scripts/render-cabinet-3d.sh writes it from
the LEGEND rows of cad/assemblies/cabinet-3d.scad).
Run by scripts/render-cabinet-3d.sh.
"""

import base64
import gzip
import html
import json
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile

import numpy as np

NS = "{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}"


def colour(text):
    """'#RRGGBB' or '#RRGGBBAA' as four floats in [0, 1]."""
    h = text.lstrip("#")
    if len(h) == 6:
        h += "FF"
    return [int(h[i:i + 2], 16) / 255 for i in range(0, 8, 2)]


def read_3mf(path):
    with zipfile.ZipFile(path) as z:
        name = next(n for n in z.namelist() if n.endswith(".model"))
        root = ET.fromstring(z.read(name))
    materials = {}
    for group in root.iter(NS + "basematerials"):
        materials[group.get("id")] = [colour(b.get("displaycolor")) for b in group.iter(NS + "base")]
    vertices, triangles, colours = [], [], []
    for obj in root.iter(NS + "object"):
        mesh = obj.find(NS + "mesh")
        if mesh is None:
            continue
        base = len(vertices)
        for v in mesh.iter(NS + "vertex"):
            vertices.append((float(v.get("x")), float(v.get("y")), float(v.get("z"))))
        default = (obj.get("pid"), obj.get("pindex", "0"))
        for t in mesh.iter(NS + "triangle"):
            triangles.append((base + int(t.get("v1")), base + int(t.get("v2")), base + int(t.get("v3"))))
            pid, p1 = t.get("pid", default[0]), t.get("p1", default[1])
            colours.append(tuple(materials[pid][int(p1)]) if pid in materials else (0.8, 0.8, 0.8, 1.0))
    return np.array(vertices, dtype=np.float64), np.array(triangles, dtype=np.uint32), colours


def pack(vertices, triangles, colours):
    lo, hi = vertices.min(axis=0), vertices.max(axis=0)
    scale = (hi - lo) / 65535
    scale[scale == 0] = 1
    q = np.round((vertices - lo) / scale).astype(np.uint16)
    palette = sorted(set(colours), key=lambda c: (c[3] < 1, c))   # opaque first
    index = {c: i for i, c in enumerate(palette)}
    order = np.argsort([index[c] for c in colours], kind="stable")
    tris = triangles[order]
    groups, start = [], 0
    counts = np.bincount([index[c] for c in colours], minlength=len(palette))
    for c, k in zip(palette, counts):
        groups.append({"colour": c, "start": int(start) * 3, "count": int(k) * 3})
        start += k
    header = json.dumps({"lo": lo.tolist(), "scale": scale.tolist(), "vertices": len(q), "groups": groups}).encode()
    pad = (-len(header)) % 4
    qb = q.astype("<u2").tobytes()
    blob = struct.pack("<I", len(header) + pad) + header + b" " * pad + qb + b"\0" * ((-len(qb)) % 4) + tris.astype("<u4").tobytes()
    return base64.b64encode(gzip.compress(blob, 9)).decode(), len(tris)


PAGE = """<!doctype html>
<html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>__TITLE__</title>
<style>
html, body { margin: 0; height: 100%; font-family: system-ui, sans-serif; color: #1d2330; background: #f4f5f7; }
canvas { width: 100%; height: 100%; display: block; touch-action: none; }
#panel { position: absolute; top: 10px; left: 10px; background: #ffffffd9; padding: 8px 12px; border-radius: 6px; font-size: 14px; max-width: 26em; }
#panel h1 { font-size: 16px; margin: 0 0 4px; }
#panel ul { list-style: none; padding: 0; margin: 6px 0 0; font-size: 12px; max-height: 55vh; overflow-y: auto; }
#panel li span { display: inline-block; width: 12px; height: 12px; margin-right: 2px; border: 1px solid #888; vertical-align: middle; }
</style>
<canvas id="c"></canvas>
<div id="panel"><h1>__TITLE__</h1>
<div>Drag: turn. Wheel or pinch: zoom. Shift-drag or right-drag: pan.</div>
<label><input type="checkbox" id="glass" checked> see-through parts: carcass, fronts, shaft plates</label>
<div id="info"></div>__LEGEND__</div>
<script id="mesh" type="application/octet-stream">__DATA__</script>
<script>
"use strict";
(async () => {
  const bytes = Uint8Array.from(atob(document.getElementById("mesh").textContent.trim()), ch => ch.charCodeAt(0));
  const buf = await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream("gzip"))).arrayBuffer();
  const hlen = new DataView(buf).getUint32(0, true);
  const head = JSON.parse(new TextDecoder().decode(new Uint8Array(buf, 4, hlen)));
  const pos = new Uint16Array(buf, 4 + hlen, head.vertices * 3);
  const off = 4 + hlen + head.vertices * 6;
  const idx = new Uint32Array(buf, off + (4 - off % 4) % 4);
  const canvas = document.getElementById("c");
  const gl = canvas.getContext("webgl2", { antialias: true });
  if (!gl) { document.getElementById("info").textContent = "This browser has no WebGL 2."; return; }
  const sh = (type, src) => { const s = gl.createShader(type); gl.shaderSource(s, src); gl.compileShader(s); return s; };
  const prog = gl.createProgram();
  gl.attachShader(prog, sh(gl.VERTEX_SHADER, `#version 300 es
    in vec3 q; uniform vec3 lo, sc; uniform mat4 mvp; out vec3 w;
    void main() { w = lo + q * sc; gl_Position = mvp * vec4(w, 1.0); }`));
  gl.attachShader(prog, sh(gl.FRAGMENT_SHADER, `#version 300 es
    precision highp float; in vec3 w; uniform vec4 col; uniform vec3 eye; out vec4 o;
    void main() { vec3 n = normalize(cross(dFdx(w), dFdy(w))); vec3 l = normalize(eye - w);
      float k = 0.35 + 0.65 * abs(dot(n, l)); o = vec4(col.rgb * k, col.a); }`));
  gl.linkProgram(prog); gl.useProgram(prog);
  const vb = gl.createBuffer(); gl.bindBuffer(gl.ARRAY_BUFFER, vb); gl.bufferData(gl.ARRAY_BUFFER, pos, gl.STATIC_DRAW);
  const loc = gl.getAttribLocation(prog, "q"); gl.enableVertexAttribArray(loc); gl.vertexAttribPointer(loc, 3, gl.UNSIGNED_SHORT, false, 0, 0);
  const ib = gl.createBuffer(); gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, ib); gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, idx, gl.STATIC_DRAW);
  const u = n => gl.getUniformLocation(prog, n);
  gl.uniform3fv(u("lo"), head.lo); gl.uniform3fv(u("sc"), head.scale);
  const span = head.scale.map(s => s * 65535);
  let target = head.lo.map((l, i) => l + span[i] / 2), dist = 1.5 * Math.hypot(...span), yaw = -2.2, pitch = 0.45;
  document.getElementById("info").textContent = (idx.length / 3) + " triangles";
  const glass = document.getElementById("glass");
  const SEE = __SEE__;   // the see-through parts' colours, [r, g, b, a], from the legend
  const isSee = c => SEE.some(e => e.every((v, i) => Math.abs(v - c[i]) < 0.006));
  function mul(a, b) { const r = new Float32Array(16); for (let i = 0; i < 4; i++) for (let j = 0; j < 4; j++) { let s = 0; for (let k = 0; k < 4; k++) s += a[k * 4 + j] * b[i * 4 + k]; r[i * 4 + j] = s; } return r; }
  function draw() {
    const W = canvas.clientWidth * devicePixelRatio, H = canvas.clientHeight * devicePixelRatio;
    if (canvas.width !== W || canvas.height !== H) { canvas.width = W; canvas.height = H; }
    gl.viewport(0, 0, W, H); gl.clearColor(0.957, 0.961, 0.969, 1); gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
    const eye = [target[0] + dist * Math.cos(pitch) * Math.cos(yaw), target[1] + dist * Math.cos(pitch) * Math.sin(yaw), target[2] + dist * Math.sin(pitch)];
    const f = target.map((t, i) => t - eye[i]), fl = Math.hypot(...f); f.forEach((v, i) => f[i] = v / fl);
    let s = [f[1] * 1 - f[2] * 0, f[2] * 0 - f[0] * 1, 0]; const sl = Math.hypot(...s); s = s.map(v => v / sl);
    const up = [s[1] * f[2] - s[2] * f[1], s[2] * f[0] - s[0] * f[2], s[0] * f[1] - s[1] * f[0]];
    const view = new Float32Array([s[0], up[0], -f[0], 0, s[1], up[1], -f[1], 0, s[2], up[2], -f[2], 0,
      -(s[0] * eye[0] + s[1] * eye[1] + s[2] * eye[2]), -(up[0] * eye[0] + up[1] * eye[1] + up[2] * eye[2]), f[0] * eye[0] + f[1] * eye[1] + f[2] * eye[2], 1]);
    const near = dist / 50, far = dist * 10, t = 1 / Math.tan(0.35), a = W / H;
    const proj = new Float32Array([t / a, 0, 0, 0, 0, t, 0, 0, 0, 0, (far + near) / (near - far), -1, 0, 0, 2 * far * near / (near - far), 0]);
    gl.uniformMatrix4fv(u("mvp"), false, mul(proj, view)); gl.uniform3fv(u("eye"), eye);
    gl.enable(gl.DEPTH_TEST);
    for (const pass of [0, 1]) {
      if (pass === 1) { gl.enable(gl.BLEND); gl.blendFunc(gl.SRC_ALPHA, gl.ONE_MINUS_SRC_ALPHA); gl.depthMask(false); gl.enable(gl.CULL_FACE); }
      for (const g of head.groups) {
        if ((g.colour[3] < 1) !== (pass === 1) || (!glass.checked && isSee(g.colour))) continue;
        gl.uniform4fv(u("col"), g.colour); gl.drawElements(gl.TRIANGLES, g.count, gl.UNSIGNED_INT, g.start * 4);
      }
      gl.depthMask(true); gl.disable(gl.BLEND); gl.disable(gl.CULL_FACE);
    }
  }
  let drag = null; const pts = new Map();
  canvas.addEventListener("contextmenu", e => e.preventDefault());
  canvas.addEventListener("pointerdown", e => { canvas.setPointerCapture(e.pointerId); pts.set(e.pointerId, [e.clientX, e.clientY]); drag = { pan: e.shiftKey || e.button === 2 }; });
  canvas.addEventListener("pointerup", e => { pts.delete(e.pointerId); if (!pts.size) drag = null; });
  canvas.addEventListener("pointermove", e => {
    if (!drag || !pts.has(e.pointerId)) return;
    const [x0, y0] = pts.get(e.pointerId), dx = e.clientX - x0, dy = e.clientY - y0;
    if (pts.size === 2) {
      const [a, b] = [...pts.values()], d0 = Math.hypot(a[0] - b[0], a[1] - b[1]);
      pts.set(e.pointerId, [e.clientX, e.clientY]);
      const [c, d] = [...pts.values()], d1 = Math.hypot(c[0] - d[0], c[1] - d[1]);
      if (d0 > 0) dist *= d0 / d1;
    } else if (drag.pan) {
      const k = dist / canvas.clientHeight;
      target[0] += k * (dx * Math.sin(yaw) + dy * Math.sin(pitch) * Math.cos(yaw));
      target[1] += k * (-dx * Math.cos(yaw) + dy * Math.sin(pitch) * Math.sin(yaw));
      target[2] += k * dy * Math.cos(pitch);
      pts.set(e.pointerId, [e.clientX, e.clientY]);
    } else {
      yaw -= dx * 0.008; pitch = Math.max(-1.5, Math.min(1.5, pitch + dy * 0.008));
      pts.set(e.pointerId, [e.clientX, e.clientY]);
    }
    requestAnimationFrame(draw);
  });
  canvas.addEventListener("wheel", e => { e.preventDefault(); dist *= Math.exp(e.deltaY * 0.001); requestAnimationFrame(draw); }, { passive: false });
  glass.addEventListener("change", draw);
  addEventListener("resize", draw);
  draw();
})();
</script>
</html>
"""


def read_legend(path):
    """Rows (colours, alpha, kind, label) of the legend file."""
    rows = []
    with open(path, encoding="utf-8") as f:
        for line in f:
            if line.strip():
                hexes, alpha, kind, label = line.rstrip("\n").split("|", 3)
                rows.append((hexes.split(";"), float(alpha), kind, label))
    return rows


def legend_html(rows):
    items = []
    for hexes, alpha, kind, label in rows:
        swatches = "".join(f'<span style="background:{h}"></span>' for h in hexes)
        items.append(f"<li>{swatches} {html.escape(label)}{' (see-through)' if kind == 'see' else ''}</li>")
    return "<ul>" + "".join(items) + "</ul>"


def main():
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    title = sys.argv[4] if len(sys.argv) > 4 else "Carousel, the whole unit as designed so far"
    vertices, triangles, colours = read_3mf(sys.argv[1])
    legend = read_legend(sys.argv[3])
    see = [colour(h)[:3] + [a] for hexes, a, kind, _ in legend if kind == "see" for h in hexes]
    data, count = pack(vertices, triangles, colours)
    page = PAGE.replace("__TITLE__", html.escape(title)).replace("__LEGEND__", legend_html(legend))
    page = page.replace("__SEE__", json.dumps(see)).replace("__DATA__", data)
    with open(sys.argv[2], "w", encoding="utf-8") as f:
        f.write(page)
    print(f"{sys.argv[2]}: {count} triangles, {len(data) // 1024} KiB of mesh")


if __name__ == "__main__":
    main()
