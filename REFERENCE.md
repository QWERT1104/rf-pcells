# Layout reference

[Installation](README.md) · [Via mapping](VIA_MAPPING.md) · [Original names](MIGRATION.md)

Dimensions are in µm. Each table records three calls, with the first listed parameter set to its default and two selected test values. A selected value can coincide with the default. The other inputs stay at their defaults. These are regression baselines and do not describe every legal input. Via counts refer to objects. Terminal names describe the default layout and do not specify extracted port order.

## MomCapacitor

Interdigitated two-terminal capacitor. The finger count is per plate.

[Mom.il](Mom.il) · `RFP_MomCapacitor_v1/layout` · `rfpInstallMomCapacitor("MyRfLab")`

**Default terminals**  `P1`, `P2`

| Case | `fingers_per_plate` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 5 | 7.6 | 3.2 | 16 | 0 |
| A | 1 | 1.2 | 3.2 | 8 | 0 |
| B | 400 | 639.6 | 3.2 | 806 | 0 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `fingers_per_plate` | int | `5` |
| `finger_gap` | float | `0.4` |
| `finger_width` | float | `0.4` |
| `finger_length` | float | `2.0` |
| `plate_height` | float | `0.4` |

## DifferentialCPW

Differential coplanar line with two slots in a rectangular reference plane.

[Dcpw.il](Dcpw.il) · `RFP_DifferentialCPW_v1/layout` · `rfpInstallDifferentialCPW("MyRfLab")`

**Default terminals**  `P1`, `P2`, `P3`, `P4`, `GND_L`, `GND_R`

| Case | `L` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 100.0 | 124 | 44 | 13 | 0 |
| A | 10.0 | 34 | 44 | 13 | 0 |
| B | 1000.0 | 1024 | 44 | 13 | 0 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `L` | float | `100.0` |
| `Wsig` | float | `4.0` |
| `GapSig` | float | `12.0` |
| `GroundExtension` | float | `12.0` |
| `SigLayer` | string | `"M9"` |
| `GndLayer` | string | `"M8"` |

## MarchandBalun

Marchand balun with an enclosing ground ring and a shared differential reference.

[Marchand.il](Marchand.il) · `RFP_MarchandBalun_v1/layout` · `rfpInstallMarchandBalun("MyRfLab")`

**Default terminals**  `AVSSBL`, `AVSSBR`, `AVSSTL`, `AVSSTR`, `AVSS_REF_L`, `AVSS_REF_R`, `IN`, `OPEN`, `SL`, `DiffN`, `DiffP`, `AVSS_REF_DIFF`, `SR`

| Case | `MainLength` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 500.0 | 548 | 58 | 20 | 0 |
| A | 50.0 | 98 | 58 | 20 | 0 |
| B | 1000.0 | 1048 | 58 | 20 | 0 |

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

## DifferentialLange

Differential coupled lines with independent signal layers and two side references.

[Lange.il](Lange.il) · `RFP_DifferentialLange_v1/layout` · `rfpInstallDifferentialLange("MyRfLab")`

**Default terminals**  `Diff_N`, `Diff_P`, `I_N`, `I_P`, `Q_N`, `Q_P`, `ISO_N`, `ISO_P`, `AVSSL`, `AVSSR`

| Case | `SignalLineWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 4.0 | 183 | 67 | 18 | 0 |
| A | 2.0 | 183 | 59 | 18 | 0 |
| B | 12.0 | 183 | 99 | 18 | 0 |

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

## SplitXfmr4Stacked

Four-secondary tapered transformer with M8 and AP sections and a ground ring.

[Split4.il](Split4.il) · `RFP_SplitXfmr4Stacked_v1/layout` · `rfpInstallSplitXfmr4Stacked("MyRfLab")`

**Default terminals**  `AVSS`, `Outer_P1`, `Outer_P2`, `Inner_P1`, `Inner_P2`, `Inner_P1_M8`, `Inner_P2_M8`, `Inner_P7_AP`, `Inner_P8_AP`, `Inner_P3`, `Inner_P4`, `Inner_P3_M8`, `Inner_P4_M8`, `Inner_P5_AP`, `Inner_P6_AP`, `Inner_P5`, `Inner_P6`, `Inner_P5_M8`, `Inner_P6_M8`, `Inner_P3_AP`, `Inner_P4_AP`, `Inner_P7`, `Inner_P8`, `Inner_P7_M8`, `Inner_P8_M8`, `Inner_P1_AP`, `Inner_P2_AP`

| Case | `InnerW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 38.0 | 120 | 166 | 96 | 0 |
| A | 20.0 | 102 | 166 | 96 | 0 |
| B | 400.0 | 482 | 166 | 96 | 0 |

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

## SplitXfmr2

Two-secondary transformer with a fixed primary window and an optional ground ring.

[Split2.il](Split2.il) · `RFP_SplitXfmr2_v1/layout` · `rfpInstallSplitXfmr2("MyRfLab")`

**Default terminals**  `Outer_P1`, `Outer_P2`, `CTP`, `Inner_P1`, `Inner_P2`, `CTN_DOWN`, `Inner_P3`, `Inner_P4`, `CTN_UP`

| Case | `OuterW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 70.0 | 94 | 74 | 24 | 0 |
| A | 20.0 | 44 | 74 | 24 | 0 |
| B | 400.0 | 424 | 74 | 24 | 0 |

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

## SplitXfmr3

Three-secondary tapered transformer with selectable metals and a ground ring.

[Split3.il](Split3.il) · `RFP_SplitXfmr3_v1/layout` · `rfpInstallSplitXfmr3("MyRfLab")`

**Default terminals**  `AVSS`, `Outer_P1`, `Outer_P2`, `Inner_P1`, `Inner_P2`, `Inner_P3`, `Inner_P4`, `Inner_P5`, `Inner_P6`

| Case | `InnerW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 38.0 | 120 | 144 | 33 | 0 |
| A | 20.0 | 102 | 144 | 33 | 0 |
| B | 400.0 | 482 | 144 | 33 | 0 |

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

## FoldedXfmr1

Folded transformer with independent winding dimensions and a reversible secondary.

[Fold1.il](Fold1.il) · `RFP_FoldedXfmr1_v1/layout` · `rfpInstallFoldedXfmr1("MyRfLab")`

**Default terminals**  `SEC_P`, `SEC_N`, `CTN`, `PRI_P`, `PRI_N`, `CTP`, `AVSS`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 48.0 | 144 | 144 | 21 | 0 |
| A | 28.0 | 124 | 144 | 21 | 0 |
| B | 500.0 | 596 | 144 | 21 | 0 |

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

## FoldedXfmr3

Folded transformer with two M9 secondary sections and one AP section.

[Fold3.il](Fold3.il) · `RFP_FoldedXfmr3_v1/layout` · `rfpInstallFoldedXfmr3("MyRfLab")`

**Default terminals**  `SEC_M9_BOT_P`, `SEC_M9_BOT_N`, `SEC_M9_TOP_P`, `SEC_M9_TOP_N`, `SEC_AP_P`, `SEC_AP_N`, `Outer_P1`, `Outer_P2`, `CT`, `AVSS`

| Case | `UnitWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 20.0 | 124 | 145 | 34 | 0 |
| A | 20.0 | 124 | 145 | 34 | 0 |
| B | 400.0 | 504 | 145 | 34 | 0 |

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

## FoldedXfmr4

Folded transformer with two M9 sections plus two selectable secondary layers.

[Fold4.il](Fold4.il) · `RFP_FoldedXfmr4_v1/layout` · `rfpInstallFoldedXfmr4("MyRfLab")`

**Default terminals**  `SEC_M9_BOT_P`, `SEC_M9_BOT_N`, `SEC_M9_TOP_P`, `SEC_M9_TOP_N`, `SEC_LOWER_P`, `SEC_LOWER_N`, `SEC_UPPER_P`, `SEC_UPPER_N`, `Outer_P1`, `Outer_P2`, `AVSS`

| Case | `UnitWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 20.0 | 124 | 145 | 40 | 0 |
| A | 20.0 | 124 | 145 | 40 | 0 |
| B | 400.0 | 504 | 145 | 40 | 0 |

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

## Figure8Tuned1

Figure-eight primary with one mirrored secondary per lobe.

[Eight1.il](Eight1.il) · `RFP_Figure8Tuned1_v1/layout` · `rfpInstallFigure8Tuned1("MyRfLab")`

**Default terminals**  `PRI_TOP_P`, `PRI_TOP_N`, `PRI_BOT_P`, `PRI_BOT_N`, `CTP`, `SEC_TOP_P`, `SEC_TOP_N`, `CTN_TOP`, `SEC_BOT_P`, `SEC_BOT_N`, `CTN_BOT`, `AVSS`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 48.0 | 144 | 204 | 34 | 0 |
| A | 28.0 | 124 | 204 | 34 | 0 |
| B | 500.0 | 596 | 204 | 34 | 0 |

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

## Figure8Tuned2

Figure-eight primary with two secondaries per lobe and a reversible inner section.

[Eight2.il](Eight2.il) · `RFP_Figure8Tuned2_v1/layout` · `rfpInstallFigure8Tuned2("MyRfLab")`

**Default terminals**  `PRI_TOP_P`, `PRI_TOP_N`, `PRI_BOT_P`, `PRI_BOT_N`, `CTP`, `SEC_TOP1_P`, `SEC_TOP1_N`, `CTN_TOP1`, `SEC_BOT1_P`, `SEC_BOT1_N`, `CTN_BOT1`, `SEC_TOP2_P`, `SEC_TOP2_N`, `CTN_TOP2`, `SEC_BOT2_P`, `SEC_BOT2_N`, `CTN_BOT2`, `AVSS`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 48.0 | 144 | 204 | 50 | 0 |
| A | 28.0 | 124 | 204 | 50 | 0 |
| B | 500.0 | 596 | 204 | 50 | 0 |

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

## Figure8Tuned3

Figure-eight primary with three secondaries per lobe and per-section width controls.

[Eight3.il](Eight3.il) · `RFP_Figure8Tuned3_v1/layout` · `rfpInstallFigure8Tuned3("MyRfLab")`

**Default terminals**  `PRI_TOP_P`, `PRI_TOP_N`, `PRI_BOT_P`, `PRI_BOT_N`, `CTP`, `SEC_TOP1_P`, `SEC_TOP1_N`, `CTN_TOP1`, `SEC_BOT1_P`, `SEC_BOT1_N`, `CTN_BOT1`, `SEC_TOP2_P`, `SEC_TOP2_N`, `CTN_TOP2`, `SEC_BOT2_P`, `SEC_BOT2_N`, `CTN_BOT2`, `SEC_TOP3_P`, `SEC_TOP3_N`, `CTN_TOP3`, `SEC_BOT3_P`, `SEC_BOT3_N`, `CTN_BOT3`

| Case | `PrimaryInnerWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 48.0 | 56 | 86 | 60 | 0 |
| A | 28.0 | 40 | 86 | 60 | 0 |
| B | 500.0 | 508 | 86 | 60 | 0 |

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

## RectangularTuned4

Rectangular magnetically tunable inductor with four secondary loops.

[Rect4.il](Rect4.il) · `RFP_RectangularTuned4_v1/layout` · `rfpInstallRectangularTuned4("MyRfLab")`

**Default terminals**  `FineSmall_SEL_P1`, `FineSmall_SEL_P2`, `FineLarge_M9_P1`, `FineLarge_M9_P2`, `CoarseSmall_SEL_P1`, `CoarseSmall_SEL_P2`, `CoarseLarge_M9_P1`, `CoarseLarge_M9_P2`, `Outer_P1`, `Outer_P2`, `AVSS`

| Case | `SecInnerW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 38.0 | 142 | 194 | 50 | 0 |
| A | 20.0 | 124 | 194 | 50 | 0 |
| B | 400.0 | 504 | 194 | 50 | 0 |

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

## DiCADArray

Differential capacitor with a selectable number of switch bars per side and a ground ring.

[DiCADArray.il](DiCADArray.il) · `RFP_DiCADArray_v1/layout` · `rfpInstallDiCADArray("MyRfLab")`

**Default terminals**  `P`, `N`, `SW_P<10:0>`, `SW_N<10:0>`, `AVSS`

Each switch bus has `n_sw` individually named bars per side. For the default count, indices run from 0 to 10.

| Case | `body_lineW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 2.0 | 78 | 84.4 | 75 | 0 |
| A | 2.0 | 78 | 84.4 | 75 | 0 |
| B | 12.0 | 98 | 84.4 | 75 | 0 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `body_lineW` | float | `2.0` |
| `body_layer` | string | `"M9"` |
| `body_gap` | float | `2.0` |
| `m8_bar_gap_x` | float | `2.0` |
| `top_extension` | float | `4.0` |
| `n_sw` | int | `11` |
| `m8_bar_len_x` | float | `6.0` |
| `m8_bar_h_y` | float | `0.4` |
| `m8_bar_gap_y` | float | `0.4` |
| `ground_gap` | float | `24.0` |
| `ground_width` | float | `12.0` |

## SplitXfmr4Layered

Four secondary windings with independent layer selection and a tapered height profile.

[SplitXfmr4Layered.il](SplitXfmr4Layered.il) · `RFP_SplitXfmr4Layered_v1/layout` · `rfpInstallSplitXfmr4Layered("MyRfLab")`

**Default terminals**  `AVSS`, `Outer_P1`, `Outer_P2`, `Inner_P1`, `Inner_P2`, `Inner_P3`, `Inner_P4`, `Inner_P5`, `Inner_P6`, `Inner_P7`, `Inner_P8`

| Case | `InnerW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 38.0 | 120 | 166 | 40 | 0 |
| A | 20.0 | 102 | 166 | 40 | 0 |
| B | 400.0 | 482 | 166 | 40 | 0 |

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
| `Inner4Layer` | string | `"M9"` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |

## TiledXfmr

Tiled transformer with three independently staggered groups and weighted section heights.

[TiledXfmr.il](TiledXfmr.il) · `RFP_TiledXfmr_v1/layout` · `rfpInstallTiledXfmr("MyRfLab")`

**Default terminals**  `PP`, `PN`, `PCT`, `S1A`, `S1B`, `S2A`, `S2B`, `S3A`, `S3B`, `S4A`, `S4B`

Set each group count with `g1N`, `g2N` or `g3N`. For four sections, `g1Heights="1 2 2 1"` weights the middle pair twice as heavily as the ends. An empty string uses taper weights. Layer and flip sequences repeat within a group. Openings shift with `g1GapX` and its counterparts. Provide enough space for all sections. Check for overlaps across groups. This geometry exposes pins on the winding layer.

| Case | `pW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 40.0 | 56 | 126 | 39 | 0 |
| A | 32.0 | 48 | 126 | 39 | 0 |
| B | 100.0 | 116 | 126 | 39 | 0 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `pW` | float | `40.0` |
| `pLayer2` | string | `"none"` |
| `pLayer` | string | `"M9"` |
| `pH` | float | `100.0` |
| `pWs` | float | `8.0` |
| `pWt` | float | `8.0` |
| `pWb` | float | `8.0` |
| `pGap` | float | `12.0` |
| `pFeed` | float | `6.0` |
| `pWf` | float | `6.0` |
| `pCt` | float | `4.0` |
| `pWct` | float | `4.0` |
| `g1N` | int | `4` |
| `g1Layers` | string | `"AP"` |
| `g1Dx` | float | `-5.0` |
| `g1Y0` | float | `-4.0` |
| `g1Y1` | float | `102.0` |
| `g1Taper` | float | `1.0` |
| `g1Heights` | string | `""` |
| `g1Ws` | float | `2.0` |
| `g1Wt` | float | `2.0` |
| `g1Sep` | float | `2.0` |
| `g1Gap` | float | `2.0` |
| `g1Flip` | string | `"0"` |
| `g1GapX` | float | `0.0` |
| `g2N` | int | `0` |
| `g2Layers` | string | `"M9"` |
| `g2Dx` | float | `2.0` |
| `g2Y0` | float | `0.0` |
| `g2Y1` | float | `100.0` |
| `g2Taper` | float | `1.0` |
| `g2Heights` | string | `""` |
| `g2Ws` | float | `2.0` |
| `g2Wt` | float | `2.0` |
| `g2Sep` | float | `2.0` |
| `g2Gap` | float | `2.0` |
| `g2Flip` | string | `"1"` |
| `g2GapX` | float | `0.0` |
| `g3N` | int | `0` |
| `g3Layers` | string | `"M8"` |
| `g3Dx` | float | `-5.0` |
| `g3Y0` | float | `-1.0` |
| `g3Y1` | float | `99.0` |
| `g3Taper` | float | `1.0` |
| `g3Heights` | string | `""` |
| `g3Ws` | float | `2.0` |
| `g3Wt` | float | `2.0` |
| `g3Sep` | float | `2.0` |
| `g3Gap` | float | `2.0` |
| `g3Flip` | string | `"1"` |
| `g3GapX` | float | `0.0` |

## OctagonalCT

Octagonal inductor with a center tap and crossovers between winding layers.

[OctagonalCT.il](OctagonalCT.il) · `RFP_OctagonalCT_v1/layout` · `rfpInstallOctagonalCT("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `TOP`, `BOTTOM`, `TAP`

| Case | `w` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 6.0 | 88 | 100 | 50 | 10 |
| A | 3.0 | 70 | 76.1 | 50 | 10 |
| B | 20.0 | 172 | 212 | 50 | 10 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `w` | float | `6.0` |
| `nr` | int | `3` |
| `rad` | float | `20.0` |
| `spacing` | float | `3.0` |
| `ctapw` | float | `1.0` |
| `pinSize` | float | `2.0` |

## LangeCoupler

Single-ended Lange coupler with interleaved fingers and crossover bridges.

[LangeCoupler.il](LangeCoupler.il) · `RFP_LangeCoupler_v1/layout` · `rfpInstallLangeCoupler("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `P1`, `P3`, `P2`, `P4`, `AVSSL`, `AVSSR`

| Case | `LineWidth` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 4.0 | 334 | 100 | 23 | 14 |
| A | 2.0 | 330 | 92 | 20 | 7 |
| B | 12.0 | 350 | 140 | 23 | 14 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `LineWidth` | float | `4.0` |
| `LineGap` | float | `2.0` |
| `LineLength` | float | `250.0` |
| `FingerCount` | int | `2` |
| `GroundWidth` | float | `12.0` |
| `GroundGap` | float | `24.0` |

## Figure8Switch

Figure-eight inductor with switch leads and dedicated landing pads.

[Figure8Switch.il](Figure8Switch.il) · `RFP_Figure8Switch_v1/layout` · `rfpInstallFigure8Switch("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `AVSS`, `P3`, `P4`, `P1`, `P2`, `CT`, `SW1`, `SW2`, `SW3`, `SW4`

| Case | `InnerW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 50.0 | 134 | 196 | 29 | 4 |
| A | 30.0 | 114 | 196 | 29 | 4 |
| B | 600.0 | 684 | 196 | 29 | 4 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `InnerW` | float | `50.0` |
| `InnerH` | float | `50.0` |
| `LineW` | float | `12.0` |
| `PinGap` | float | `2.0` |
| `M8LineW` | float | `1.0` |
| `M8PinSize` | float | `1.0` |
| `GroundGap` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |

## Figure8SideTuned4

Figure-eight primary with grounded side loops and four central tuning sections.

[Figure8SideTuned4.il](Figure8SideTuned4.il) · `RFP_Figure8SideTuned4_v1/layout` · `rfpInstallFigure8SideTuned4("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `AVSS`, `P3`, `P4`, `P1`, `P2`, `CT`, `SW3`, `SW4`, `SW1`, `SW2`, `CTR_BOT_TUNE_P1`, `CTR_BOT_TUNE_P2`, `CTR_BOT_TUNE_CT1`, `CTR_TOP_TUNE_P1`, `CTR_TOP_TUNE_P2`, `CTR_TOP_TUNE_CT1`, `LEFT_BOT_TUNE_P1`, `LEFT_BOT_TUNE_P2`, `RIGHT_BOT_TUNE_P1`, `RIGHT_BOT_TUNE_P2`, `LEFT_TOP_TUNE_P1`, `LEFT_TOP_TUNE_P2`, `RIGHT_TOP_TUNE_P1`, `RIGHT_TOP_TUNE_P2`, `CTR_BOT_TUNE_P3`, `CTR_BOT_TUNE_P4`, `CTR_BOT_TUNE_CT2`, `CTR_TOP_TUNE_P3`, `CTR_TOP_TUNE_P4`, `CTR_TOP_TUNE_CT2`, `LEFT_BOT_TUNE_P3`, `LEFT_BOT_TUNE_P4`, `RIGHT_BOT_TUNE_P3`, `RIGHT_BOT_TUNE_P4`, `LEFT_TOP_TUNE_P3`, `LEFT_TOP_TUNE_P4`, `RIGHT_TOP_TUNE_P3`, `RIGHT_TOP_TUNE_P4`, `CTR_BOT_TUNE_P5`, `CTR_BOT_TUNE_P6`, `CTR_BOT_TUNE_CT3`, `CTR_TOP_TUNE_P5`, `CTR_TOP_TUNE_P6`, `CTR_TOP_TUNE_CT3`, `LEFT_BOT_TUNE_P5`, `LEFT_BOT_TUNE_P6`, `RIGHT_BOT_TUNE_P5`, `RIGHT_BOT_TUNE_P6`, `LEFT_TOP_TUNE_P5`, `LEFT_TOP_TUNE_P6`, `RIGHT_TOP_TUNE_P5`, `RIGHT_TOP_TUNE_P6`, `CTR_BOT_TUNE_P7`, `CTR_BOT_TUNE_P8`, `CTR_BOT_TUNE_CT4`, `CTR_TOP_TUNE_P7`, `CTR_TOP_TUNE_P8`, `CTR_TOP_TUNE_CT4`, `LEFT_BOT_TUNE_P7`, `LEFT_BOT_TUNE_P8`, `RIGHT_BOT_TUNE_P7`, `RIGHT_BOT_TUNE_P8`, `LEFT_TOP_TUNE_P7`, `LEFT_TOP_TUNE_P8`, `RIGHT_TOP_TUNE_P7`, `RIGHT_TOP_TUNE_P8`

| Case | `InnerW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 50.0 | 128 | 152 | 185 | 16 |
| A | 30.0 | 108 | 152 | 185 | 16 |
| B | 600.0 | 678 | 152 | 185 | 16 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `InnerW` | float | `50.0` |
| `InnerH` | float | `34.0` |
| `LineW` | float | `6.0` |
| `PinGap` | float | `2.0` |
| `SwitchLineW` | float | `2.0` |
| `SwitchPinSize` | float | `1.0` |
| `TaperRatio` | float | `1.3` |
| `TuneLineW` | float | `2.0` |
| `SecondarySectionYOffset` | float | `-2.0` |
| `PrimarySecondaryXOffset` | float | `-2.0` |
| `PrimarySecondaryOuterYOffset` | float | `-3.0` |
| `PrimarySecondaryCenterYOffset` | float | `-5.0` |
| `Secondary13Layer` | string | `"M8"` |
| `Secondary24Layer` | string | `"AP"` |
| `Secondary1Flip` | boolean | `nil` |
| `Secondary2Flip` | boolean | `nil` |
| `Secondary3Flip` | boolean | `nil` |
| `Secondary4Flip` | boolean | `nil` |
| `FlipAllSecondaries` | boolean | `nil` |
| `GroundGapX` | float | `24.0` |
| `GroundGapY` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |

## RectSideTuned4

Rectangular primary with side loops and reversible central sections.

[RectSideTuned4.il](RectSideTuned4.il) · `RFP_RectSideTuned4_v1/layout` · `rfpInstallRectSideTuned4("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `AVSS`, `P1`, `P2`, `CT`, `CTR_TUNE_P1`, `CTR_TUNE_P2`, `CTR_TUNE_CT1`, `LEFT_TUNE_P1`, `LEFT_TUNE_P2`, `RIGHT_TUNE_P1`, `RIGHT_TUNE_P2`, `CTR_TUNE_P3`, `CTR_TUNE_P4`, `CTR_TUNE_CT2`, `LEFT_TUNE_P3`, `LEFT_TUNE_P4`, `RIGHT_TUNE_P3`, `RIGHT_TUNE_P4`, `CTR_TUNE_P5`, `CTR_TUNE_P6`, `CTR_TUNE_CT3`, `LEFT_TUNE_P5`, `LEFT_TUNE_P6`, `RIGHT_TUNE_P5`, `RIGHT_TUNE_P6`, `CTR_TUNE_P7`, `CTR_TUNE_P8`, `CTR_TUNE_CT4`, `LEFT_TUNE_P7`, `LEFT_TUNE_P8`, `RIGHT_TUNE_P7`, `RIGHT_TUNE_P8`

| Case | `OuterW` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 44.0 | 128 | 112 | 93 | 8 |
| A | 20.0 | 104 | 112 | 93 | 8 |
| B | 400.0 | 484 | 112 | 93 | 8 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `OuterW` | float | `44.0` |
| `OuterH` | float | `28.0` |
| `OuterLineW` | float | `6.0` |
| `PinGap` | float | `2.0` |
| `TaperRatio` | float | `1.3` |
| `TuneLineW` | float | `2.0` |
| `SecondarySectionYOffset` | float | `-2.0` |
| `PrimarySecondaryXOffset` | float | `-2.0` |
| `PrimarySecondaryBottomYOffset` | float | `-3.0` |
| `PrimarySecondaryTopYOffset` | float | `-5.0` |
| `Secondary13Layer` | string | `"M8"` |
| `Secondary24Layer` | string | `"AP"` |
| `Secondary1Flip` | boolean | `nil` |
| `Secondary2Flip` | boolean | `nil` |
| `Secondary3Flip` | boolean | `nil` |
| `Secondary4Flip` | boolean | `nil` |
| `FlipAllSecondaries` | boolean | `nil` |
| `GroundGapX` | float | `24.0` |
| `GroundGapY` | float | `24.0` |
| `GroundWidth` | float | `12.0` |
| `GroundLayer` | string | `"M9"` |

## StackedMom

Interdigitated plates spanning a selectable range of adjacent metal layers.

[StackedMom.il](StackedMom.il) · `RFP_StackedMom_v1/layout` · `rfpInstallStackedMom("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `PLUS`, `MINUS`

| Case | `fingers_per_plate` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 12 | 2.35 | 1.55 | 84 | 4 |
| A | 1 | 0.25 | 1.55 | 18 | 4 |
| B | 40 | 7.95 | 1.55 | 252 | 4 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `fingers_per_plate` | int | `12` |
| `finger_gap` | float | `0.05` |
| `finger_width` | float | `0.05` |
| `finger_length` | float | `1.0` |
| `plate_height` | float | `0.25` |
| `start_metal` | int | `1` |
| `stop_metal` | int | `3` |

## GuardedStackedMom

Upper finger capacitor over a fine-pitch stack with an enclosing ground ring.

[GuardedStackedMom.il](GuardedStackedMom.il) · `RFP_GuardedStackedMom_v1/layout` · `rfpInstallGuardedStackedMom("MyRfLab")`

Load the [privately mapped copy](VIA_MAPPING.md) of this file.

**Default terminals**  `P1`, `P2`, `AVSS`

| Case | `fingers_per_plate` | Width | Height | Shapes | Vias |
| --- | ---: | ---: | ---: | ---: | ---: |
| Default | 5 | 79.6 | 76.4 | 489 | 12 |
| A | 1 | 73.2 | 76.4 | 97 | 12 |
| B | 40 | 135.6 | 76.4 | 3919 | 12 |

| Parameter | SKILL type | Default |
| --- | --- | --- |
| `fingers_per_plate` | int | `5` |
| `finger_gap` | float | `0.4` |
| `finger_width` | float | `0.4` |
| `finger_length` | float | `2.0` |
| `plate_height` | float | `1.0` |
| `cfmom_plate_height` | float | `1.0` |
| `cfmom_finger_gap` | float | `0.05` |
| `cfmom_finger_width` | float | `0.05` |
| `cfmom_vertical_plate_gap` | float | `0.12` |
| `cfmom_bottom_metal` | int | `2` |
| `ground_gap` | float | `24.0` |
| `ground_width` | float | `12.0` |
| `ground_layer` | string | `"M9"` |
