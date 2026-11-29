# Bill of Materials & Cut List — Toddlers Fort V1

Complete Bunnings shopping list, modular 11-panel cut schedule, Panels 3 & 4 first-build cut sheet, and platform deck / accessory materials for **Toddlers Fort V1** (`1600 × 1600 mm` outer footprint, `1420 mm` inner span between corner posts, `600 mm` deck height, `600 mm` upper toddler safety railing, `600 mm` post embedment).

> **Source Spreadsheets:**
> - Cleaned full BOM & 11-panel cut list: [bom/bunnings_bom_full_and_cut_list.csv](./bom/bunnings_bom_full_and_cut_list.csv)
> - Panels 3 & 4 first-build cut sheet: [bom/panels_3_and_4_first_build_cut_sheet.csv](./bom/panels_3_and_4_first_build_cut_sheet.csv)
> - Original Google Sheets exports (verbatim): [bom/raw/](./bom/raw/)
> - Original Google Sheet: [Toddler Fort - Bunnings BOM (Posts & Panels)](https://docs.google.com/spreadsheets/d/1mTnkONamnGm4Vr9_ZAkRQThlttiGf4Hc4pCAr1D0tyI/edit)

---

## 1. Bunnings Shopping List — Posts & 11 Pre-Fabricated Panels (`1.8 m` Framing & `3.0 m` Slats)

*Note: For a toddler play structure, prefer Non-Arsenic (LOSP / Copper Azole / MicroPro) H3/H4 treated pine, sand all cut edges (`80–120 grit`), and prime/paint or oil all timber before children use the fort.*

| Item | Bunnings Specification | Qty | Cut Yield & Notes |
| :--- | :--- | :--- | :--- |
| **Main Corner Posts** | `90 × 90 mm`, `1800 mm` (`1.8 m`) H4 Treated Pine Post | **4 lengths** | `600 mm` concreted in-ground + `600 mm` lower fort + `600 mm` upper railing (`1200 mm` above ground). |
| **Panel Framing Timber** | `90 × 45 mm`, `1800 mm` (`1.8 m`) H3 Treated Pine Framing | **20 lengths** *(or 21 without reusing offcuts)* | • Boards 1–9 (`9` lengths): `9 × 1420 mm` full-width plates; save four `~377 mm` offcuts to cut the `4 × 285 mm` plates for Panels 6 & 7.<br>• Boards 10–17 (`8` lengths): `24 × 510 mm` vertical studs (`3` per board = `1530 mm`).<br>• Boards 18–19 (`2` lengths): `2 × 485 mm` + `2 × 385 mm` per board (`1740 mm`) for Panels 8–11.<br>• Board 20 (`1` length): `2 × 410 mm` split bottom plates for Panel 1 (`820 mm`, leaving `980 mm` spare). |
| **Panel Wooden Slats** | `90 × 22 mm`, `3000 mm` (`3.0 m`) H3 Treated Pine Decking | **18 lengths** *(5 slats @ `597 mm` = 90)* **OR 22 lengths** *(4 slats @ `600 mm` = 88)* | `88` vertical slats required across all 11 panels. |
| **Slat Decking Screws** | `10g × 50 mm` Galvanised or SS304 Type 17 Decking Screws | **1 box (500 pk)** | `352` screws for the `88` slats (`4` screws per slat). |
| **Frame Assembly Screws** | `14g × 75 mm` Zenith Galvanised Hex Head Timber Screws | **1 box (100 pk)** | `8` screws per panel frame (`~96` screws total). Pre-drill `4 mm` pilot holes. |
| **Post-to-Panel Batten Screws** | `14g × 100 mm` Zenith Galvanised Bugle Head Batten Screws | **1 box (100 pk)** | Bolting panels to the 4 corner posts and anchoring mini-panels to deck joists (`~60` screws). |
| **Rapid Set Concrete** | `20 kg` Bastion or Dunlop Rapid Set Concrete | **8 bags** | `2` bags per post hole (`600 mm` deep × `300 mm` wide). |

---

## 2. Full 11-Panel Cut List & OpenSCAD Color Key

Matches [cad/toddler_fort_exploded_numbered.scad](./cad/toddler_fort_exploded_numbered.scad) and [docs/panel-assembly-and-installation-guide.md](./docs/panel-assembly-and-installation-guide.md).

| Panel # | Model Color | Location & Dimensions | `90 × 45 mm` Framing Cuts | `90 × 22 mm` Slats (`600 mm`) | Slat Gap / Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Panel 1** | Crimson (Red) | Front Lower Doorway (`1420 × 600 mm`, `600 mm` center opening) | `1 × 1420 mm` top plate, `2 × 410 mm` split bottom plates, `4 × 510 mm` studs | `8` slats (`4` left + `4` right) | `~16 mm` gap; split bottom plate eliminates trip bar |
| **Panel 2** | Dark Orange | Back Lower Solid (`1420 × 600 mm`, under ramp) | `2 × 1420 mm` plates, `2 × 510 mm` studs | `14` slats | `12.3 mm` gap |
| **Panel 3** | Gold (Yellow) | Left Lower Solid **[BUILD FIRST]** (`1420 × 600 mm`, under ladder) | `2 × 1420 mm` plates, `2 × 510 mm` studs | `14` slats | `12.3 mm` gap (`1541 mm` square diagonal) |
| **Panel 4** | Lime Green | Right Lower Solid **[BUILD FIRST]** (`1420 × 600 mm`, under slide) | `2 × 1420 mm` plates, `2 × 510 mm` studs | `14` slats | `12.3 mm` gap (`1541 mm` square diagonal) |
| **Panel 5** | Dodger Blue | Front Upper Solid Railing (`1420 × 600 mm`, above doorway) | `2 × 1420 mm` plates, `2 × 510 mm` studs | `14` slats | `12.3 mm` gap |
| **Panel 6** | Blue Violet | Back Upper Ramp Mini-Panel A (`285 × 600 mm`) | `2 × 285 mm` plates, `2 × 510 mm` studs | `3` slats | `7.5 mm` gap; cut plates from `377 mm` offcuts |
| **Panel 7** | Deep Pink | Back Upper Ramp Mini-Panel B (`285 × 600 mm`) | `2 × 285 mm` plates, `2 × 510 mm` studs | `3` slats | `7.5 mm` gap; cut plates from `377 mm` offcuts |
| **Panel 8** | Dark Turquoise | Left Upper Ladder Mini-Panel A (`385 × 600 mm`) | `2 × 385 mm` plates, `2 × 510 mm` studs | `4` slats | `8.3 mm` gap (`650 mm` opening between 8 & 9) |
| **Panel 9** | Coral | Left Upper Ladder Mini-Panel B (`385 × 600 mm`) | `2 × 385 mm` plates, `2 × 510 mm` studs | `4` slats | `8.3 mm` gap |
| **Panel 10** | Yellow Green | Right Upper Slide Mini-Panel A (`485 × 600 mm`) | `2 × 485 mm` plates, `2 × 510 mm` studs | `5` slats | `8.75 mm` gap (`450 mm` opening between 10 & 11) |
| **Panel 11** | Orchid | Right Upper Slide Mini-Panel B (`485 × 600 mm`) | `2 × 485 mm` plates, `2 × 510 mm` studs | `5` slats | `8.75 mm` gap |
| **TOTAL** | **11 Panels** | — | `9× 1420`, `2× 410`, `4× 285`, `4× 385`, `4× 485`, `24× 510 mm` | **`88` slats** | — |

---

## 3. Platform Deck & Accessories Materials

| Item | Bunnings Specification | Qty | Purpose & Cut Notes |
| :--- | :--- | :--- | :--- |
| **Platform Subframe Joists** | `90 × 45 mm`, `1800 mm` (`1.8 m`) H3 Treated Pine | **7 lengths** | `7 × 1420 mm` (`2` outer ledgers + `5` internal joists at `237–355 mm` centers — satisfies Ekodeck `<= 400–450 mm` max span). |
| **Joist Hangers & Nails** | Pryda `45 × 90 mm` Timber Joist Hangers + `35 mm` Connector Nails | **10 hangers + 1 box** | Supports the `5` internal deck joists inside the front/back ledgers. |
| **Deck Floor — Ekodeck Composite Option** | Ekodeck `137 × 23 mm`, `5400 mm` (`5.4 m`) Moonlight/Nightfall (`p0650065`) | **4 lengths** *(deck only)* **OR 5 lengths** *(+ ramp treads)* | `3` cuts per `5.4 m` length (`12` pieces):<br>• **Option A (`1600 mm` full span):** `11` boards × `137 mm` + `10 × 6 mm` gaps = `1567 mm` (`1` spare; notch corners around posts).<br>• **Option B (`1420 mm` inner span):** `10` boards × `137 mm` + `9 × 5.5 mm` gaps = `1419.5 mm` (`2` spares; `4 × ~1130 mm` offcuts yield 4 free `800 mm` ramp treads). |
| **Deck Floor & Ramp Treads — Pine Option** | `90 × 22 mm`, `3000 mm` (`3.0 m`) H3 Treated Pine Decking | **12–17 lengths** | Each `1600 mm` deck cut leaves a `1400 mm` offcut yielding either `1 × 800 mm` ramp tread or `2 × 600 mm` panel slats. |
| **Slatted Ramp Stringers** | `90 × 45 mm`, `3000 mm` (`3.0 m`) H3 Treated Pine | **1 length** | Cut into `2 × 1166 mm` angled stringers (`~31°` ramp slope over `1000 mm` base, `800 mm` wide). |
| **Rope Ladder Rungs** | `30 mm × 1200 mm` Porta Tasmanian Oak Dowel (or `32 mm` Pine) | **2 lengths** | Cut into `4 × 600 mm` rungs; seal with outdoor marine varnish/oil. |
| **Rope Ladder Side Ropes** | `12 mm × 10 m` Grunt Braided Polyester Rope | **1 pack** | Cut in half; figure-eight stopper knots under each rung (`~180 mm` spacing). |
| **Rope Ladder Anchors** | `M10 × 120 mm` Galvanised Eye Bolts (with nuts & large washers) | **2 bolts** | Bolted through the left top-plate to anchor the rope ladder. |
| **Toddler Slide** | `1800 mm` long × `400 mm` wide (`600 mm` drop, `~19.5°` angle) | **1 unit (existing)** | Owner-supplied; mounts in the `450 mm` Right upper opening. |

---

## 4. Quick-Start Cut Sheet: Panels 3 & 4 (Build First)

- **Pull from stack:** `6` lengths of `90 × 45 mm` (`1.8 m`) framing, `6` lengths (at `597 mm`) or `7` lengths (at `600 mm`) of `90 × 22 mm` (`3.0 m`) decking, `16 × 14g × 75 mm` hex framing screws, `112 × 10g × 50 mm` decking screws.
- **Boards #1–#4 (`1.8 m` framing):** Cut `1 × 1420 mm` plate from each board; **save all four `~377 mm` offcuts** for Panels 6 & 7 (`285 mm` plates).
- **Boards #5–#6 (`1.8 m` framing):** Cut `3 × 510 mm` studs from each (`4` for Panels 3 & 4 + `2` ready for Panel 2).
- **Square check:** Outer frame `1420 × 600 mm`, exact diagonal = **`1541 mm`**.
- **Slat spacing:** `14` slats per panel, flush at both outer edges, **`12.3 mm` (`12 mm`)** spacer shim across the `13` internal gaps.

---

## 5. 3D Printed & CNC Parts (Workshop Extensions)

No 3D-printed (Bambu Lab A1) or CNC-routed (LowRider v4) parts were required for the initial V1 timber build. Any future V1 accessories (e.g., bolt-cap safety covers, router templates, steering wheel mount, or custom signage) should follow [.agents/rules/workshop-constraints.md](./.agents/rules/workshop-constraints.md) and export via `./scripts/export-cad.sh`.
