# RF PCells for Virtuoso

**24 parameterized RF layouts in Cadence SKILL.** RFIC designers can change winding geometry, layer assignment and grounding while keeping named terminals and a regression baseline for each cell. A researcher can share a generator, parameter values and port map without distributing a layout database.

![Six generated layouts with pin and metal colors, scaled independently](layouts.svg)

[Device reference](REFERENCE.md) · [Migration guide](MIGRATION.md) · [Verification and contributions](CONTRIBUTING.md) · [Changelog](CHANGELOG.md)

## Try a capacitor

Start Virtuoso in this checkout. Use a writable scratch library attached to a technology with M8 drawing and pin purposes. Replace `MyRfLab` with its name in the CIW.

```lisp
load("./Mom.il")
rfpInstallMomCapacitor("MyRfLab")
```

Place `RFP_MomCapacitor_v1/layout`. Five fingers per plate give ten fingers and a 7.6 × 3.2 µm bounding box. Change `fingers_per_plate` to 1 and check for 1.2 × 3.2 µm. The named terminals are P1 and P2.

**Working without Virtuoso?** Read the [parameter tables and measured dimensions](REFERENCE.md), or use the companion [RF Passive Toolkit](https://github.com/QWERT1104/rf-passive-toolkit) to try a 100 fF series model in Python. Its synthetic networks are independent examples. To connect both projects, export your own EM sweep, record the actual signal and reference order, then pass that order to the toolkit.

## Choose an installation

| Group | What it needs | Fresh-session regression |
| --- | --- | --- |
| Core · 17 cells | Compatible layers and purposes | 51 cases |
| Mapped · 7 cells | Local standard via definitions and compatible landings | 21 cases |
| Legacy · 14 original names | Original API for existing scripts | 42 compatibility checks |

The legacy rows cover the original 14 designs. The library contains 24 distinct generators. The new names distinguish the differential Lange geometry from the single-ended coupler, and stacked secondaries from independent layer choices.

### Core library

Use an empty scratch library. Each installer rejects existing target names. Batch installation checks for collisions before writing. A later error can leave a partial installation.

```lisp
load("./Install.il")
rfpInstallCore("MyRfBatch")
```

Restart Virtuoso in the same directory. Run the test in the new session with an unused scratch cell name. The test creates overlapping instances for measurement and closes the layout without saving those instances.

```lisp
load("./Smoke.il")
rfpSmokeCore("MyRfBatch" "CheckCore")
```

Expect `RFP_OK 17 core cells, 51 geometry checks`. For the seven optional cells follow [the via mapping guide](VIA_MAPPING.md). Existing users can keep `rfpInstallAll` and `rfpSmoke` for the original 14 names.

## Device index

The source links open the SKILL implementations. Select a generator name for dimensions, parameter defaults and terminal names. The installer for `Name` is `rfpInstallName` and the layout cell is `RFP_Name_v1`.

### Core generators

| Generator | Source | Geometry | Terminals |
| --- | --- | --- | ---: |
| [MomCapacitor](REFERENCE.md#momcapacitor) | [Mom.il](Mom.il) | Interdigitated two-terminal capacitor. The finger count is per plate. | 2 |
| [DifferentialCPW](REFERENCE.md#differentialcpw) | [Dcpw.il](Dcpw.il) | Differential coplanar line with two slots in a rectangular reference plane. | 6 |
| [MarchandBalun](REFERENCE.md#marchandbalun) | [Marchand.il](Marchand.il) | Marchand balun with an enclosing ground ring and a shared differential reference. | 13 |
| [DifferentialLange](REFERENCE.md#differentiallange) | [Lange.il](Lange.il) | Differential coupled lines with independent signal layers and two side references. | 10 |
| [SplitXfmr4Stacked](REFERENCE.md#splitxfmr4stacked) | [Split4.il](Split4.il) | Four-secondary tapered transformer with M8 and AP sections and a ground ring. | 27 |
| [SplitXfmr2](REFERENCE.md#splitxfmr2) | [Split2.il](Split2.il) | Two-secondary transformer with a fixed primary window and an optional ground ring. | 9 |
| [SplitXfmr3](REFERENCE.md#splitxfmr3) | [Split3.il](Split3.il) | Three-secondary tapered transformer with selectable metals and a ground ring. | 9 |
| [FoldedXfmr1](REFERENCE.md#foldedxfmr1) | [Fold1.il](Fold1.il) | Folded transformer with independent winding dimensions and a reversible secondary. | 7 |
| [FoldedXfmr3](REFERENCE.md#foldedxfmr3) | [Fold3.il](Fold3.il) | Folded transformer with two M9 secondary sections and one AP section. | 10 |
| [FoldedXfmr4](REFERENCE.md#foldedxfmr4) | [Fold4.il](Fold4.il) | Folded transformer with two M9 sections plus two selectable secondary layers. | 11 |
| [Figure8Tuned1](REFERENCE.md#figure8tuned1) | [Eight1.il](Eight1.il) | Figure-eight primary with one mirrored secondary per lobe. | 12 |
| [Figure8Tuned2](REFERENCE.md#figure8tuned2) | [Eight2.il](Eight2.il) | Figure-eight primary with two secondaries per lobe and a reversible inner section. | 18 |
| [Figure8Tuned3](REFERENCE.md#figure8tuned3) | [Eight3.il](Eight3.il) | Figure-eight primary with three secondaries per lobe and per-section width controls. | 23 |
| [RectangularTuned4](REFERENCE.md#rectangulartuned4) | [Rect4.il](Rect4.il) | Rectangular magnetically tunable inductor with four secondary loops. | 11 |
| [DiCADArray](REFERENCE.md#dicadarray) | [DiCADArray.il](DiCADArray.il) | Differential capacitor with a selectable number of switch bars per side and a ground ring. | 25 |
| [SplitXfmr4Layered](REFERENCE.md#splitxfmr4layered) | [SplitXfmr4Layered.il](SplitXfmr4Layered.il) | Four secondary windings with independent layer selection and a tapered height profile. | 11 |
| [TiledXfmr](REFERENCE.md#tiledxfmr) | [TiledXfmr.il](TiledXfmr.il) | Tiled transformer with three independently staggered groups and weighted section heights. | 11 |

### Generators with mapped vias

| Generator | Source | Geometry | Terminals |
| --- | --- | --- | ---: |
| [OctagonalCT](REFERENCE.md#octagonalct) | [OctagonalCT.il](OctagonalCT.il) | Octagonal inductor with a center tap and crossovers between winding layers. | 3 |
| [LangeCoupler](REFERENCE.md#langecoupler) | [LangeCoupler.il](LangeCoupler.il) | Single-ended Lange coupler with interleaved fingers and crossover bridges. | 6 |
| [Figure8Switch](REFERENCE.md#figure8switch) | [Figure8Switch.il](Figure8Switch.il) | Figure-eight inductor with switch leads and dedicated landing pads. | 10 |
| [Figure8SideTuned4](REFERENCE.md#figure8sidetuned4) | [Figure8SideTuned4.il](Figure8SideTuned4.il) | Figure-eight primary with grounded side loops and four central tuning sections. | 66 |
| [RectSideTuned4](REFERENCE.md#rectsidetuned4) | [RectSideTuned4.il](RectSideTuned4.il) | Rectangular primary with side loops and reversible central sections. | 32 |
| [StackedMom](REFERENCE.md#stackedmom) | [StackedMom.il](StackedMom.il) | Interdigitated plates spanning a selectable range of adjacent metal layers. | 2 |
| [GuardedStackedMom](REFERENCE.md#guardedstackedmom) | [GuardedStackedMom.il](GuardedStackedMom.il) | Upper finger capacitor over a fine-pitch stack with an enclosing ground ring. | 3 |

## What has been checked

The [regression suite](Smoke.il) passed in a fresh Virtuoso IC 26.1 session after installation. It checks CDF names, bounding boxes, shape counts, pin and net presence, terminal names and evaluation marker shapes. Core and mapped tests also check via counts. The [reference](REFERENCE.md) lists defaults for all 382 parameter entries across the 24 generators. Only one parameter per cell varies in this suite.

- Confirm the layer names, grid, pin dimensions and physical rules for your technology. No foundry files, layout databases or device models are included.
- Keep DifferentialCPW signals and ground on different layers. The ground slots have zero lateral clearance from the signal edges.
- SplitXfmr2 omits AVSS unless you enable the ground ring. SplitXfmr4Stacked exposes separate layer terminals. Determine the EM port map from the actual export.
- Geometry checks do not cover all parameter combinations, interactive callbacks, DRC, LVS, current capacity, extraction or RF performance.

## Maintenance

[Report a reproducible geometry problem](https://github.com/QWERT1104/rf-pcells/issues) with parameter values and expected dimensions. The [contribution guide](CONTRIBUTING.md) describes what to rerun when a layout, terminal or public name changes. See the [version history](CHANGELOG.md) and [MIT license](LICENSE).
