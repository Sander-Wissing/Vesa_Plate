# VESA Plate

Universal VESA mount plates and a freestanding aluminium-extrusion monitor/TV stand for a sim racing cockpit. The stand straddles a 600 mm wide cockpit.

![Stand with a 43" TV](images/stand_front.png)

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
| `openscad/monitor_stand.scad` | Stand assembly model (used for the render) |

## Stand cut list

| Qty | Part | Length | Notes |
|---|---|---|---|
| 2 | 4080 feet | 600 mm | Laid flat, with M8 levelling feet on T-nuts in the bottom slot |
| 2 | 4080 uprights | 1000 mm | 80 mm deep front to back, standing on the inner half of each foot |
| 1 | 4040 crossbar | 700 mm | Front flush with the uprights; slides up and down to set the height |
| 14 | 40-series corner brackets | | 3 per crossbar end (top, bottom, rear) and 4 per foot |

- **Clearance:** 700 mm between the uprights and between the feet, which is 50 mm each side of a 600 mm cockpit. Overall width is 860 mm.
- **Profile choice:** 2040 is fine for the crossbar. For the uprights it's too flexible with a 43" TV: an estimated sway of about 8 Hz, against about 29 Hz for 4080.
- **Height:** set the crossbar so the middle of the screen is at or just below eye level.
