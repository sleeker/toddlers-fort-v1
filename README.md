# Toddlers Fort V1

Modular flat-pack timber toddler play fort (`1600 × 1600 mm` footprint, `600 mm` deck height, `600 mm` upper toddler safety railing) designed in OpenSCAD for workshop pre-fabrication in Perth and rapid on-site assembly between four concreted `90 × 90 mm` H4 corner posts.

This project uses the shared [`workshop`](https://github.com/sleeker/workshop) repository as a Git submodule for machine constraints, OpenSCAD libraries, and CAD export tooling.

---

## Project Specifications

| Feature | Specification |
| :--- | :--- |
| **Outer Footprint** | `1600 × 1600 mm` square |
| **Inner Panel Span** | `1420 mm` (between `90 × 90 mm` corner posts) |
| **Corner Posts (4×)** | `90 × 90 mm` H4 Treated Pine, `1800 mm` long (`600 mm` buried in concrete, `600 mm` lower fort, `600 mm` upper railing) |
| **Modular Panels (11×)** | `90 × 45 mm` H3 Treated Pine frames + `90 × 22 mm` H3 Treated Pine vertical slats (`88` slats total @ `600 mm`) |
| **Platform Deck** | `90 × 45 mm` subframe (`2` ledgers + `5` joists on hangers) with `90 × 22 mm` pine or `137 × 23 mm` Ekodeck composite decking |
| **Front Face** | Lower `600 mm` crawl-through doorway (Panel 1, split bottom plate — no trip bar) + solid upper railing (Panel 5) |
| **Right Face** | Existing `1800 × 400 mm` toddler slide (`600 mm` drop, `~19.5°`) with `450 mm` upper opening (Panels 10 & 11) |
| **Back Face** | `800 mm` wide slatted climbing ramp (`1000 mm` base, `1166 mm` stringers, `~31°`) with `850 mm` upper opening (Panels 6 & 7) |
| **Left Face** | `600 mm` wide angled rope ladder (`500 mm` base, `12 mm` polyester rope, `30 mm` hardwood rungs) with `650 mm` upper opening (Panels 8 & 9) |

---

## Finished Product Photos

*Photos from the shared Google Photos album (`https://photos.app.goo.gl/6PeTCN4imLY1rqQE9`) live in [`photos/finished/`](./photos/finished/).*

<!-- FINISHED_PHOTOS_GALLERY -->

---

## Repository Layout

```text
toddlers-fort-v1/
├── README.md                                            # Project overview & quick reference
├── BOM.md                                               # Complete Bunnings BOM, 11-panel cut list & Ekodeck deck option
├── .agents/
│   ├── rules/workshop-constraints.md                    # Workshop CAD & machine constraints
│   └── skills.json                                      # Links workshop/skills
├── scripts/
│   └── export-cad.sh                                    # Batch OpenSCAD STL/DXF export helper
├── workshop/                                            # Git submodule (github.com/sleeker/workshop)
├── cad/
│   ├── toddler_fort_full.scad                           # Final assembled fort (wood slats + deck + accessories)
│   ├── toddler_fort_exploded_numbered.scad              # Numbered (1–11) & color-coded exploded panel view
│   ├── toddler_fort_exploded_wood.scad                  # Wood-colored exploded view (4 posts + 11 panels)
│   └── archive/                                         # Earlier design iterations (v0 concept & Ekodeck cladding drafts)
├── bom/
│   ├── bunnings_bom_full_and_cut_list.csv               # Cleaned & complete Bunnings BOM + 11-panel cut list
│   ├── panels_3_and_4_first_build_cut_sheet.csv         # First-build quick-start cut sheet (Panels 3 & 4)
│   └── raw/                                             # Verbatim CSV exports from original Google Sheet
├── docs/
│   └── panel-assembly-and-installation-guide.md         # Step-by-step fabrication & on-site installation guide
├── chats/
│   └── 2026-10-15_toddler-play-structure-openscad-model.md # Complete archived Gemini design chat
├── exports/
│   ├── stl/                                             # Future 3D-printed parts (Bambu Lab A1)
│   └── dxf/                                             # Future CNC sheet parts (LowRider v4)
└── photos/
    └── finished/                                        # Finished product photography
```

---

## Key Project Files

- **OpenSCAD Models:**
  - [cad/toddler_fort_full.scad](./cad/toddler_fort_full.scad) — Full assembled fort (`4` posts, `11` panels, deck, slide, ramp, rope ladder)
  - [cad/toddler_fort_exploded_numbered.scad](./cad/toddler_fort_exploded_numbered.scad) — Numbered (`1–11`) & color-coded exploded view matching the cut list
  - [cad/toddler_fort_exploded_wood.scad](./cad/toddler_fort_exploded_wood.scad) — Wood-finish exploded view of the posts & panels
- **Bill of Materials & Cut Sheets:**
  - [BOM.md](./BOM.md) — Consolidated BOM, 11-panel cut schedule, Panels 3 & 4 quick-start guide, and Ekodeck deck option
  - [bom/bunnings_bom_full_and_cut_list.csv](./bom/bunnings_bom_full_and_cut_list.csv)
  - [bom/panels_3_and_4_first_build_cut_sheet.csv](./bom/panels_3_and_4_first_build_cut_sheet.csv)
- **Build Instructions:**
  - [docs/panel-assembly-and-installation-guide.md](./docs/panel-assembly-and-installation-guide.md) — Workshop batch-cutting, frame assembly, slat spacing, and on-site concreting/installation
- **Original Design Chat:**
  - [chats/2026-10-15_toddler-play-structure-openscad-model.md](./chats/2026-10-15_toddler-play-structure-openscad-model.md) — Complete archived transcript from `https://share.gemini.google/Yl9FKZ47QhZh`

---

## Cloning & Workshop Submodule Setup

```bash
git clone --recurse-submodules <repo-url>
# Or after cloning:
git submodule update --init --recursive
```

To pull the latest hardware specs or OpenSCAD helper libraries from `workshop`:

```bash
git submodule update --remote --merge workshop
git add workshop && git commit -m "Update workshop submodule"
```
