# RF PCells for Virtuoso

Build RF passive layouts from SKILL source. The 14 generators cover interdigitated capacitors, coupled lines, baluns, multi-winding transformers and magnetically tunable inductors. Each file defines a standalone installer, a parameter form (CDF) and the geometry of one versioned layout cell.

![Default geometry of six devices, drawn from their layout rectangles at independent scales](layouts.svg)

## Try one cell

Use Cadence Virtuoso with a writable **scratch library** attached to a compatible technology. Start in the repository root. Replace `MyRfLab` with your library name in these CIW commands.

```lisp
load("./Mom.il")
rfpInstallMom("MyRfLab")
```

Place `RFP_Mom_v1/layout` in a new layout. Set `fingers_per_plate` to 5. You should see ten fingers, two terminals and a 7.6 × 3.2 µm bounding box at the other defaults. Try one finger per plate to get 1.2 × 3.2 µm.

## Install and test the library

Start with an empty library for this batch. If you already tried the example above, use a different library. The installer checks every target name before writing and refuses to overwrite existing cells. A failed batch may leave partially installed cells.

```lisp
load("./Install.il")
rfpInstallAll("MyRfBatch")
```

Restart Virtuoso in the same directory to exercise persisted PCells without the installer functions in memory. Choose an unused scratch cell name for the test. It opens a disposable layout, creates overlapping instances for measurement and closes it without saving the instances.

```lisp
load("./Smoke.il")
rfpSmoke("MyRfBatch" "Check01")
```

Expect `RFP_OK 14 cells, 42 geometry checks`. Each case checks the bounding box, shape count, terminal names, pin and net presence, and marker/error shapes. The suite also checks CDF parameter names. See the [parameter and terminal reference](REFERENCE.md) for test inputs and measured defaults.

## Device index

Load the linked file and call its installer with your library name. The cell name follows `RFP_<file stem>_v1`.

| Source | Installer | Geometry | Default terminals |
| --- | --- | --- | ---: |
| [Mom.il](Mom.il) | `rfpInstallMom` | Interdigitated two-terminal capacitor. The finger count is per plate. | 2 |
| [Dcpw.il](Dcpw.il) | `rfpInstallDcpw` | Differential coplanar line with two slots in a rectangular reference plane. | 6 |
| [Marchand.il](Marchand.il) | `rfpInstallMarchand` | Marchand balun with an enclosing ground ring and a shared differential reference. | 13 |
| [Lange.il](Lange.il) | `rfpInstallLange` | Differential coupled lines with independent signal layers and two side references. | 10 |
| [Split4.il](Split4.il) | `rfpInstallSplit4` | Four-secondary tapered transformer with M8 and AP sections and a ground ring. | 27 |
| [Split2.il](Split2.il) | `rfpInstallSplit2` | Two-secondary transformer with a fixed primary window and an optional ground ring. | 9 |
| [Split3.il](Split3.il) | `rfpInstallSplit3` | Three-secondary tapered transformer with selectable metals and a ground ring. | 9 |
| [Fold1.il](Fold1.il) | `rfpInstallFold1` | Folded transformer with independent winding dimensions and a reversible secondary. | 7 |
| [Fold3.il](Fold3.il) | `rfpInstallFold3` | Folded transformer with two M9 secondary sections and one AP section. | 10 |
| [Fold4.il](Fold4.il) | `rfpInstallFold4` | Folded transformer with two M9 sections plus two selectable secondary layers. | 11 |
| [Eight1.il](Eight1.il) | `rfpInstallEight1` | Figure-eight primary with one mirrored secondary per lobe. | 12 |
| [Eight2.il](Eight2.il) | `rfpInstallEight2` | Figure-eight primary with two secondaries per lobe and a reversible inner section. | 18 |
| [Eight3.il](Eight3.il) | `rfpInstallEight3` | Figure-eight primary with three secondaries per lobe and per-section width controls. | 23 |
| [Rect4.il](Rect4.il) | `rfpInstallRect4` | Rectangular magnetically tunable inductor with four secondary loops. | 11 |

## Technology and verification

- The examples use symbolic metal names such as `M8`, `M9` and `AP`, with `drawing` and `pin` purposes. Dcpw also offers lower ground layers. Rect4 uses the label purpose for pin text and optional diagnostics. Map layers, purposes, pin sizes, rounding and parameter limits to your technology before use. No technology database, process rules, device models or vias are supplied.
- Keep Dcpw signals and ground on different layers. Its slots have zero lateral clearance from the signal edges. Same-layer placement can short the conductors.
- Split2 omits the ground ring by default. Enabling it adds AVSS. Split4 exposes separate layer-specific terminals. Connect windings and references explicitly when building an EM model.
- The included regression passed on Virtuoso IC 26.1 in a fresh session. It checks generated geometry against recorded baselines. It does not cover every parameter combination, interactive form callbacks, DRC, LVS, extraction or RF performance. Check spacing, continuity and current paths before fabrication.

## Contributing

For a geometry issue, include the cell, parameter values, expected and measured dimensions, and a minimal reproducer. Keep private technology data and design databases out of issues. For a new cell, use a distinct function prefix and versioned cell name, then add a regression case and update the reference.

[MIT license](LICENSE)
