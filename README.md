# VESA Plate

Universal VESA mount plates for mounting a monitor or TV to aluminium extrusion. They're used on the freestanding [Monitor_Stand](https://github.com/Sander-Wissing/Monitor_Stand) for a sim racing cockpit.

![TV plate](images/plate_tv.png)

## Plates

Two plates, both 5 mm aluminium (5052/5083/6061) or 3 mm mild steel, with R8 corners. All positions are from the plate centre.

| Plate | Size | VESA patterns |
|---|---|---|
| Monitor | 240 × 240 mm | 75×75, 100×100, 200×100, 200×200 |
| TV | 440 × 340 mm | adds 300×200, 300×300, 400×200, 400×300 |

| Holes | Diameter |
|---|---|
| 75×75, 100×100 (M4) | 4.5 mm |
| 200×100, 200×200 (M6) | 6.6 mm |
| 300 and 400 patterns (M8, or M6 with washers) | 8.5 mm |
| Crossbar holes at x = ±75 (and ±125 on the TV plate), y = −10, 0, +10 | 6.6 mm |

Crossbar holes:
- **4040 crossbar:** use the middle hole.
- **2040 crossbar:** use the middle hole if it's 20 tall, or the outer two if it's 40 tall.
- **Bolts:** M6 (M5 for 2040) with washers into T-nuts.

Avoid a 4080 crossbar standing on edge: the 75×75 screw heads would hit it.

## Files

| Path | What |
|---|---|
| `solidcraft/vesa_plate_monitor.sc` | SolidCraft design (master): sketches "VESA monitor plate" and "VESA tv plate" |
| `dxf/` | Cutting files for laser or waterjet, exported from SolidCraft (true arcs, mm) |
| `drawings/vesa_plate_drawing.pdf` | Drilling drawing. The monitor plate page is 1:1 on A3 (print at 100% and check the 100 mm bar). The TV plate page has a coordinate table |
| `drawings/make_drawing.py` | Script that generates the drawing (matplotlib) |
| `openscad/vesa_plate.scad` | OpenSCAD fallback version of the plates |
| `images/plate_tv.png` | Preview of the TV plate DXF |

## Stand

The stand this plate bolts to (cut list, joints, model) is in [Sander-Wissing/Monitor_Stand](https://github.com/Sander-Wissing/Monitor_Stand).
