# Migrating existing layouts

Continue loading the original file and calling the old installer to reproduce the old cell name. The descriptive installer creates a distinct cell using the same geometry code. It leaves existing instances untouched. To migrate, copy the parent layout to a test library, replace one instance, transfer the original parameters and compare terminal names, pin locations and bounding boxes before replacing other instances.

| Original cell | New cell | Source |
| --- | --- | --- |
| `RFP_Mom_v1` | `RFP_MomCapacitor_v1` | [Mom.il](Mom.il) |
| `RFP_Dcpw_v1` | `RFP_DifferentialCPW_v1` | [Dcpw.il](Dcpw.il) |
| `RFP_Marchand_v1` | `RFP_MarchandBalun_v1` | [Marchand.il](Marchand.il) |
| `RFP_Lange_v1` | `RFP_DifferentialLange_v1` | [Lange.il](Lange.il) |
| `RFP_Split4_v1` | `RFP_SplitXfmr4Stacked_v1` | [Split4.il](Split4.il) |
| `RFP_Split2_v1` | `RFP_SplitXfmr2_v1` | [Split2.il](Split2.il) |
| `RFP_Split3_v1` | `RFP_SplitXfmr3_v1` | [Split3.il](Split3.il) |
| `RFP_Fold1_v1` | `RFP_FoldedXfmr1_v1` | [Fold1.il](Fold1.il) |
| `RFP_Fold3_v1` | `RFP_FoldedXfmr3_v1` | [Fold3.il](Fold3.il) |
| `RFP_Fold4_v1` | `RFP_FoldedXfmr4_v1` | [Fold4.il](Fold4.il) |
| `RFP_Eight1_v1` | `RFP_Figure8Tuned1_v1` | [Eight1.il](Eight1.il) |
| `RFP_Eight2_v1` | `RFP_Figure8Tuned2_v1` | [Eight2.il](Eight2.il) |
| `RFP_Eight3_v1` | `RFP_Figure8Tuned3_v1` | [Eight3.il](Eight3.il) |
| `RFP_Rect4_v1` | `RFP_RectangularTuned4_v1` | [Rect4.il](Rect4.il) |
