# Parameter and terminal reference

[Installation and test instructions](README.md) · [Regression suite](Smoke.il)

All lengths below are in µm. For each generator, the suite varies one parameter with all others at their defaults. Some bounds coincide with a default. Terminal lists describe the default layout and imply no simulation port order. A center tap or reference pin can share metal with another terminal.

## [Mom](Mom.il)

Interdigitated two-terminal capacitor. The finger count is per plate.

`RFP_Mom_v1/layout` · `rfpInstallMom("MyRfLab")`

**Terminals**  `P1`, `P2`

| Case | `fingers_per_plate` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 5 | 7.6 | 3.2 | 16 |
| Low | 1 | 1.2 | 3.2 | 8 |
| High | 400 | 639.6 | 3.2 | 806 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `fingers_per_plate` | int | `5` |
| `finger_gap` | float | `0.4` |
| `finger_width` | float | `0.4` |
| `finger_length` | float | `2.0` |
| `plate_height` | float | `0.4` |

## [Dcpw](Dcpw.il)

Differential coplanar line with two slots in a rectangular reference plane.

`RFP_Dcpw_v1/layout` · `rfpInstallDcpw("MyRfLab")`

**Terminals**  `P1`, `P2`, `P3`, `P4`, `GND_L`, `GND_R`

| Case | `L` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 100.0 | 124 | 44 | 13 |
| Low | 10.0 | 34 | 44 | 13 |
| High | 1000.0 | 1024 | 44 | 13 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `L` | float | `100.0` |
| `Wsig` | float | `4.0` |
| `GapSig` | float | `12.0` |
| `GroundExtension` | float | `12.0` |
| `SigLayer` | string | `"M9"` |
| `GndLayer` | string | `"M8"` |

## [Marchand](Marchand.il)

Marchand balun with an enclosing ground ring and a shared differential reference.

`RFP_Marchand_v1/layout` · `rfpInstallMarchand("MyRfLab")`

**Terminals**  `AVSSBL`, `AVSSBR`, `AVSSTL`, `AVSSTR`, `AVSS_REF_L`, `AVSS_REF_R`, `IN`, `OPEN`, `SL`, `DiffN`, `DiffP`, `AVSS_REF_DIFF`, `SR`

| Case | `MainLength` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 500.0 | 548 | 58 | 20 |
| Low | 50.0 | 98 | 58 | 20 |
| High | 1000.0 | 1048 | 58 | 20 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `MainLength` | float | `500.0` |
| `MainLineWidth` | float | `4.0` |
| `DifferentialLineWidth` | float | `4.0` |
| `SignalVerticalGap` | float | `2.0` |
| `LowerOpeningGap` | float | `2.0` |
| `GroundSignalGap` | float | `12.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `MainLayer` | string | `"M9"` |
| `LowerLayer` | string | `"M9"` |

## [Lange](Lange.il)

Differential coupled lines with independent signal layers and two side references.

`RFP_Lange_v1/layout` · `rfpInstallLange("MyRfLab")`

**Terminals**  `Diff_N`, `Diff_P`, `I_N`, `I_P`, `Q_N`, `Q_P`, `ISO_N`, `ISO_P`, `AVSSL`, `AVSSR`

| Case | `SignalLineWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 4.0 | 183 | 67 | 18 |
| Low | 2.0 | 183 | 59 | 18 |
| High | 12.0 | 183 | 99 | 18 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `SignalLineWidth` | float | `4.0` |
| `InnerGap` | float | `1.0` |
| `OuterInnerGap` | float | `1.0` |
| `CoupledLength` | float | `135.0` |
| `GroundWidth` | float | `12.0` |
| `SignalGroundGap` | float | `12.0` |
| `Q_P_Layer` | string | `"M9"` |
| `Diff_P_Layer` | string | `"M9"` |
| `Diff_N_Layer` | string | `"M9"` |
| `Q_N_Layer` | string | `"M9"` |

## [Split4](Split4.il)

Four-secondary tapered transformer with M8 and AP sections and a ground ring.

`RFP_Split4_v1/layout` · `rfpInstallSplit4("MyRfLab")`

**Terminals**  `AVSS`, `Outer_P1`, `Outer_P2`, `Inner_P1`, `Inner_P2`, `Inner_P1_M8`, `Inner_P2_M8`, `Inner_P7_AP`, `Inner_P8_AP`, `Inner_P3`, `Inner_P4`, `Inner_P3_M8`, `Inner_P4_M8`, `Inner_P5_AP`, `Inner_P6_AP`, `Inner_P5`, `Inner_P6`, `Inner_P5_M8`, `Inner_P6_M8`, `Inner_P3_AP`, `Inner_P4_AP`, `Inner_P7`, `Inner_P8`, `Inner_P7_M8`, `Inner_P8_M8`, `Inner_P1_AP`, `Inner_P2_AP`

| Case | `InnerW` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 38.0 | 120 | 166 | 96 |
| Low | 20.0 | 102 | 166 | 96 |
| High | 400.0 | 482 | 166 | 96 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `InnerW` | float | `38.0` |
| `InnerH` | float | `18.0` |
| `TaperRatio` | float | `1.0` |
| `InnerPinGap` | float | `2.0` |
| `InnerCoilGap` | float | `2.0` |
| `OuterInnerGap` | float | `2.0` |
| `OuterLineW` | float | `2.0` |
| `OuterPinGap` | float | `2.0` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `M8LineW` | float | `2.0` |
| `M8XOffset` | float | `4.0` |
| `APLineW` | float | `2.0` |
| `APXOffset` | float | `-2.0` |

## [Split2](Split2.il)

Two-secondary transformer with a fixed primary window and an optional ground ring.

`RFP_Split2_v1/layout` · `rfpInstallSplit2("MyRfLab")`

**Terminals**  `Outer_P1`, `Outer_P2`, `CTP`, `Inner_P1`, `Inner_P2`, `CTN_DOWN`, `Inner_P3`, `Inner_P4`, `CTN_UP`

| Case | `OuterW` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 70.0 | 94 | 74 | 24 |
| Low | 20.0 | 44 | 74 | 24 |
| High | 400.0 | 424 | 74 | 24 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `OuterW` | float | `70.0` |
| `OuterH` | float | `50.0` |
| `TaperRatio` | float | `1.4` |
| `InnerLineW` | float | `2.0` |
| `SecondarySideGap` | float | `4.0` |
| `SecondaryTopGap` | float | `4.0` |
| `SecondaryBottomGap` | float | `4.0` |
| `SecondaryVerticalGap` | float | `2.0` |
| `OuterLineW` | float | `12.0` |
| `PinGap` | float | `2.0` |
| `OuterLayer` | string | `"M9"` |
| `UpperLayer` | string | `"M9"` |
| `LowerLayer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `nil` |

## [Split3](Split3.il)

Three-secondary tapered transformer with selectable metals and a ground ring.

`RFP_Split3_v1/layout` · `rfpInstallSplit3("MyRfLab")`

**Terminals**  `AVSS`, `Outer_P1`, `Outer_P2`, `Inner_P1`, `Inner_P2`, `Inner_P3`, `Inner_P4`, `Inner_P5`, `Inner_P6`

| Case | `InnerW` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 38.0 | 120 | 144 | 33 |
| Low | 20.0 | 102 | 144 | 33 |
| High | 400.0 | 482 | 144 | 33 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `InnerW` | float | `38.0` |
| `InnerH` | float | `18.0` |
| `TaperRatio` | float | `1.0` |
| `InnerLineW` | float | `2.0` |
| `InnerPinGap` | float | `2.0` |
| `InnerCoilGap` | float | `2.0` |
| `OuterInnerGap` | float | `2.0` |
| `OuterLineW` | float | `2.0` |
| `OuterPinGap` | float | `2.0` |
| `OuterLayer` | string | `"M9"` |
| `Inner1Layer` | string | `"M9"` |
| `Inner2Layer` | string | `"M9"` |
| `Inner3Layer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |

## [Fold1](Fold1.il)

Folded transformer with independent winding dimensions and a reversible secondary.

`RFP_Fold1_v1/layout` · `rfpInstallFold1("MyRfLab")`

**Terminals**  `SEC_P`, `SEC_N`, `CTN`, `PRI_P`, `PRI_N`, `CTP`, `AVSS`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 48.0 | 144 | 144 | 21 |
| Low | 28.0 | 124 | 144 | 21 |
| High | 500.0 | 596 | 144 | 21 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `PrimaryInnerWidth` | float | `48.0` |
| `PrimaryInnerHeight` | float | `48.0` |
| `SecondaryWidth` | float | `40.0` |
| `SecondaryWidthReference` | string | `"Inner"` |
| `SecondaryInnerHeight` | float | `40.0` |
| `SecondaryLineW` | float | `2.0` |
| `SecondarySideLineW` | float | `2.0` |
| `PrimaryLineW` | float | `12.0` |
| `SecondaryCenterYOffset` | float | `0.0` |
| `FlipSecondaryTopBottom` | boolean | `nil` |
| `EnableSecondaryCoil` | boolean | `t` |
| `SecondaryLayer` | string | `"AP"` |
| `PrimaryLayer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `t` |

## [Fold3](Fold3.il)

Folded transformer with two M9 secondary sections and one AP section.

`RFP_Fold3_v1/layout` · `rfpInstallFold3("MyRfLab")`

**Terminals**  `SEC_M9_BOT_P`, `SEC_M9_BOT_N`, `SEC_M9_TOP_P`, `SEC_M9_TOP_N`, `SEC_AP_P`, `SEC_AP_N`, `Outer_P1`, `Outer_P2`, `CT`, `AVSS`

| Case | `UnitWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 20.0 | 124 | 145 | 34 |
| Low | 20.0 | 124 | 145 | 34 |
| High | 400.0 | 504 | 145 | 34 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `UnitWidth` | float | `20.0` |
| `UnitHeight` | float | `10.0` |
| `M9TopHeightRatio` | float | `2.5` |
| `APHeightRatio` | float | `1.5` |
| `M9SectionGap` | float | `2.0` |
| `APXOffset` | float | `0.0` |
| `APYOffset` | float | `0.0` |
| `M9LineW` | float | `2.0` |
| `APLineW` | float | `2.0` |
| `PinSpacing` | float | `0.5` |
| `PrimaryLineW` | float | `12.0` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `t` |
| `DebugDrawBBox` | boolean | `nil` |

## [Fold4](Fold4.il)

Folded transformer with two M9 sections plus two selectable secondary layers.

`RFP_Fold4_v1/layout` · `rfpInstallFold4("MyRfLab")`

**Terminals**  `SEC_M9_BOT_P`, `SEC_M9_BOT_N`, `SEC_M9_TOP_P`, `SEC_M9_TOP_N`, `SEC_LOWER_P`, `SEC_LOWER_N`, `SEC_UPPER_P`, `SEC_UPPER_N`, `Outer_P1`, `Outer_P2`, `AVSS`

| Case | `UnitWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 20.0 | 124 | 145 | 40 |
| Low | 20.0 | 124 | 145 | 40 |
| High | 400.0 | 504 | 145 | 40 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `UnitWidth` | float | `20.0` |
| `UnitHeight` | float | `10.0` |
| `M9TopHeightRatio` | float | `2.5` |
| `LowerSectionLayer` | string | `"AP"` |
| `UpperSectionLayer` | string | `"M8"` |
| `LowerSectionHeightRatio` | float | `1.5` |
| `UpperSectionHeightRatio` | float | `0.25` |
| `M9SectionGap` | float | `2.0` |
| `LowerSectionXOffset` | float | `0.0` |
| `LowerSectionYOffset` | float | `0.0` |
| `UpperSectionXOffset` | float | `0.0` |
| `UpperSectionYOffset` | float | `0.0` |
| `M9LineW` | float | `2.0` |
| `LowerSectionLineW` | float | `2.0` |
| `UpperSectionLineW` | float | `2.0` |
| `PinSpacing` | float | `2.0` |
| `PrimaryLineW` | float | `12.0` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `t` |
| `DebugDrawBBox` | boolean | `nil` |

## [Eight1](Eight1.il)

Figure-eight primary with one mirrored secondary per lobe.

`RFP_Eight1_v1/layout` · `rfpInstallEight1("MyRfLab")`

**Terminals**  `PRI_TOP_P`, `PRI_TOP_N`, `PRI_BOT_P`, `PRI_BOT_N`, `CTP`, `SEC_TOP_P`, `SEC_TOP_N`, `CTN_TOP`, `SEC_BOT_P`, `SEC_BOT_N`, `CTN_BOT`, `AVSS`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 48.0 | 144 | 204 | 34 |
| Low | 28.0 | 124 | 204 | 34 |
| High | 500.0 | 596 | 204 | 34 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `PrimaryInnerWidth` | float | `48.0` |
| `PrimaryInnerHeight` | float | `48.0` |
| `SecondaryWidth` | float | `40.0` |
| `SecondaryWidthReference` | string | `"Inner"` |
| `SecondaryInnerHeight` | float | `40.0` |
| `SecondaryLineW` | float | `2.0` |
| `SecondarySideLineW` | float | `2.0` |
| `PrimaryLineW` | float | `12.0` |
| `SecondaryCenterYOffset` | float | `0.0` |
| `FlipSecondaryTopBottom` | boolean | `nil` |
| `EnableSecondaryCoils` | boolean | `t` |
| `SecondaryLayer` | string | `"AP"` |
| `PrimaryLayer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `t` |

## [Eight2](Eight2.il)

Figure-eight primary with two secondaries per lobe and a reversible inner section.

`RFP_Eight2_v1/layout` · `rfpInstallEight2("MyRfLab")`

**Terminals**  `PRI_TOP_P`, `PRI_TOP_N`, `PRI_BOT_P`, `PRI_BOT_N`, `CTP`, `SEC_TOP1_P`, `SEC_TOP1_N`, `CTN_TOP1`, `SEC_BOT1_P`, `SEC_BOT1_N`, `CTN_BOT1`, `SEC_TOP2_P`, `SEC_TOP2_N`, `CTN_TOP2`, `SEC_BOT2_P`, `SEC_BOT2_N`, `CTN_BOT2`, `AVSS`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 48.0 | 144 | 204 | 50 |
| Low | 28.0 | 124 | 204 | 50 |
| High | 500.0 | 596 | 204 | 50 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `PrimaryInnerWidth` | float | `48.0` |
| `PrimaryInnerHeight` | float | `48.0` |
| `SecondaryWidth` | float | `40.0` |
| `SecondaryWidthReference` | string | `"Inner"` |
| `SecondaryInnerHeight` | float | `20.0` |
| `SectionGap` | float | `2.0` |
| `TaperRatio` | float | `1.0` |
| `SecondaryLineW` | float | `2.0` |
| `SecondarySideLineW` | float | `2.0` |
| `PrimaryLineW` | float | `12.0` |
| `CenterStrapW` | float | `0.0` |
| `SecondaryCenterYOffset` | float | `0.0` |
| `FlipSecondaryTopBottom` | boolean | `nil` |
| `FlipInnerSection` | boolean | `nil` |
| `EnableSecondaryCoils` | boolean | `t` |
| `SecondaryLayer` | string | `"AP"` |
| `PrimaryLayer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `t` |

## [Eight3](Eight3.il)

Figure-eight primary with three secondaries per lobe and per-section width controls.

`RFP_Eight3_v1/layout` · `rfpInstallEight3("MyRfLab")`

**Terminals**  `PRI_TOP_P`, `PRI_TOP_N`, `PRI_BOT_P`, `PRI_BOT_N`, `CTP`, `SEC_TOP1_P`, `SEC_TOP1_N`, `CTN_TOP1`, `SEC_BOT1_P`, `SEC_BOT1_N`, `CTN_BOT1`, `SEC_TOP2_P`, `SEC_TOP2_N`, `CTN_TOP2`, `SEC_BOT2_P`, `SEC_BOT2_N`, `CTN_BOT2`, `SEC_TOP3_P`, `SEC_TOP3_N`, `CTN_TOP3`, `SEC_BOT3_P`, `SEC_BOT3_N`, `CTN_BOT3`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 48.0 | 56 | 86 | 60 |
| Low | 28.0 | 40 | 86 | 60 |
| High | 500.0 | 508 | 86 | 60 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `PrimaryInnerWidth` | float | `48.0` |
| `PrimaryInnerHeight` | float | `38.0` |
| `SecondaryWidth` | float | `40.0` |
| `SecondaryWidthReference` | string | `"Outer"` |
| `SectionOuterWidth1` | float | `0.0` |
| `SectionOuterWidth2` | float | `0.0` |
| `SectionOuterWidth3` | float | `0.0` |
| `SectionInnerHeight1` | float | `6.0` |
| `SectionInnerHeight2` | float | `6.0` |
| `SectionInnerHeight3` | float | `6.0` |
| `FlipSection2` | boolean | `nil` |
| `FlipSection3` | boolean | `nil` |
| `SectionGap12` | float | `0.0` |
| `SectionGap23` | float | `0.0` |
| `SectionGap` | float | `2.0` |
| `SectionLineW1` | float | `0.0` |
| `SectionLineW2` | float | `0.0` |
| `SectionLineW3` | float | `0.0` |
| `SecondaryLineW` | float | `2.0` |
| `SecondarySideLineW` | float | `2.0` |
| `PrimaryLineW` | float | `4.0` |
| `CenterStrapW` | float | `2.0` |
| `SecondaryCenterYOffset` | float | `0.0` |
| `FlipSecondaryTopBottom` | boolean | `nil` |
| `EnableSecondaryCoils` | boolean | `t` |
| `SecondaryLayer` | string | `"M9"` |
| `PrimaryLayer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `EnableGroundRing` | boolean | `nil` |

## [Rect4](Rect4.il)

Rectangular magnetically tunable inductor with four secondary loops.

`RFP_Rect4_v1/layout` · `rfpInstallRect4("MyRfLab")`

**Terminals**  `FineSmall_SEL_P1`, `FineSmall_SEL_P2`, `FineLarge_M9_P1`, `FineLarge_M9_P2`, `CoarseSmall_SEL_P1`, `CoarseSmall_SEL_P2`, `CoarseLarge_M9_P1`, `CoarseLarge_M9_P2`, `Outer_P1`, `Outer_P2`, `AVSS`

| Case | `SecInnerW` | Width | Height | Shapes |
| --- | ---: | ---: | ---: | ---: |
| Default | 38.0 | 142 | 194 | 50 |
| Low | 20.0 | 124 | 194 | 50 |
| High | 400.0 | 504 | 194 | 50 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `SecInnerW` | float | `38.0` |
| `SecInnerH` | float | `18.0` |
| `FineM9HRatio` | float | `2.0` |
| `CoarseSelHRatio` | float | `1.333333` |
| `CoarseM9HRatio` | float | `2.666667` |
| `SelectableLayer` | string | `"AP"` |
| `SecLineW` | float | `2.0` |
| `SecSpacing` | float | `2.0` |
| `XOffset` | float | `4.0` |
| `YOffset` | float | `0.0` |
| `PriLineW` | float | `12.0` |
| `OpenGap` | float | `2.0` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |
| `DebugLabels` | boolean | `nil` |
