"""T-06/T-08 checks: STL watertight, DXF bounding box, PNG not blank."""
import sys

def stl(path):
    import trimesh
    m = trimesh.load(path)
    print(f"stl {path}: watertight={m.is_watertight} bounds={m.bounds.tolist()}")

def dxf(path):
    import ezdxf
    from ezdxf import bbox
    b = bbox.extents(ezdxf.readfile(path).modelspace())
    print(f"dxf {path}: size={b.size.x:.3f} x {b.size.y:.3f}")

def png(path):
    from PIL import Image
    im = Image.open(path).convert("RGB")
    px = list(im.getdata())
    bg = max(set(px), key=px.count)
    share = sum(p != bg for p in px) / len(px)
    print(f"png {path}: {im.size} differing_from_background={share:.1%}")

for arg in sys.argv[1:]:
    {"stl": stl, "dxf": dxf, "png": png}[arg.rsplit(".", 1)[1]](arg)
