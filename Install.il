; SPDX-License-Identifier: MIT
; Load this file from the repository root and call rfpInstallAll("YourScratchLib").
; An existing target aborts the batch before installation starts.
procedure(rfpInstallAll(libName)
  unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
    error("Choose an existing technology-bound library.\n"))
  foreach(cellName list(
    "RFP_Mom_v1"
    "RFP_Dcpw_v1"
    "RFP_Marchand_v1"
    "RFP_Lange_v1"
    "RFP_Split4_v1"
    "RFP_Split2_v1"
    "RFP_Split3_v1"
    "RFP_Fold1_v1"
    "RFP_Fold3_v1"
    "RFP_Fold4_v1"
    "RFP_Eight1_v1"
    "RFP_Eight2_v1"
    "RFP_Eight3_v1"
    "RFP_Rect4_v1"
  )
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
  )
  load("./Mom.il")
  rfpInstallMom(libName)
  load("./Dcpw.il")
  rfpInstallDcpw(libName)
  load("./Marchand.il")
  rfpInstallMarchand(libName)
  load("./Lange.il")
  rfpInstallLange(libName)
  load("./Split4.il")
  rfpInstallSplit4(libName)
  load("./Split2.il")
  rfpInstallSplit2(libName)
  load("./Split3.il")
  rfpInstallSplit3(libName)
  load("./Fold1.il")
  rfpInstallFold1(libName)
  load("./Fold3.il")
  rfpInstallFold3(libName)
  load("./Fold4.il")
  rfpInstallFold4(libName)
  load("./Eight1.il")
  rfpInstallEight1(libName)
  load("./Eight2.il")
  rfpInstallEight2(libName)
  load("./Eight3.il")
  rfpInstallEight3(libName)
  load("./Rect4.il")
  rfpInstallRect4(libName)
  t
)

; New API
; SPDX-License-Identifier: MIT
; Load this file from the repository root and call rfpInstallCore("YourScratchLib").
; An existing target aborts the batch before installation starts.
procedure(rfpInstallCore(libName)
  unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
    error("Choose an existing technology-bound library.\n"))
  foreach(cellName list(
    "RFP_MomCapacitor_v1"
    "RFP_DifferentialCPW_v1"
    "RFP_MarchandBalun_v1"
    "RFP_DifferentialLange_v1"
    "RFP_SplitXfmr4Stacked_v1"
    "RFP_SplitXfmr2_v1"
    "RFP_SplitXfmr3_v1"
    "RFP_FoldedXfmr1_v1"
    "RFP_FoldedXfmr3_v1"
    "RFP_FoldedXfmr4_v1"
    "RFP_Figure8Tuned1_v1"
    "RFP_Figure8Tuned2_v1"
    "RFP_Figure8Tuned3_v1"
    "RFP_RectangularTuned4_v1"
    "RFP_DiCADArray_v1"
    "RFP_SplitXfmr4Layered_v1"
    "RFP_TiledXfmr_v1"
  )
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
  )
  load("./Mom.il")
  rfpInstallMomCapacitor(libName)
  load("./Dcpw.il")
  rfpInstallDifferentialCPW(libName)
  load("./Marchand.il")
  rfpInstallMarchandBalun(libName)
  load("./Lange.il")
  rfpInstallDifferentialLange(libName)
  load("./Split4.il")
  rfpInstallSplitXfmr4Stacked(libName)
  load("./Split2.il")
  rfpInstallSplitXfmr2(libName)
  load("./Split3.il")
  rfpInstallSplitXfmr3(libName)
  load("./Fold1.il")
  rfpInstallFoldedXfmr1(libName)
  load("./Fold3.il")
  rfpInstallFoldedXfmr3(libName)
  load("./Fold4.il")
  rfpInstallFoldedXfmr4(libName)
  load("./Eight1.il")
  rfpInstallFigure8Tuned1(libName)
  load("./Eight2.il")
  rfpInstallFigure8Tuned2(libName)
  load("./Eight3.il")
  rfpInstallFigure8Tuned3(libName)
  load("./Rect4.il")
  rfpInstallRectangularTuned4(libName)
  load("./DiCADArray.il")
  rfpInstallDiCADArray(libName)
  load("./SplitXfmr4Layered.il")
  rfpInstallSplitXfmr4Layered(libName)
  load("./TiledXfmr.il")
  rfpInstallTiledXfmr(libName)
  t
)

; SPDX-License-Identifier: MIT
; Load this file from the repository root and call rfpInstallMapped("YourScratchLib" "/private/mapped").
; An existing target aborts the batch before installation starts.
procedure(rfpInstallMapped(libName directory)
  unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
    error("Choose an existing technology-bound library.\n"))
  foreach(cellName list(
    "RFP_OctagonalCT_v1"
    "RFP_LangeCoupler_v1"
    "RFP_Figure8Switch_v1"
    "RFP_Figure8SideTuned4_v1"
    "RFP_RectSideTuned4_v1"
    "RFP_StackedMom_v1"
    "RFP_GuardedStackedMom_v1"
  )
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
  )
  load(strcat(directory "/OctagonalCT.il"))
  rfpInstallOctagonalCT(libName)
  load(strcat(directory "/LangeCoupler.il"))
  rfpInstallLangeCoupler(libName)
  load(strcat(directory "/Figure8Switch.il"))
  rfpInstallFigure8Switch(libName)
  load(strcat(directory "/Figure8SideTuned4.il"))
  rfpInstallFigure8SideTuned4(libName)
  load(strcat(directory "/RectSideTuned4.il"))
  rfpInstallRectSideTuned4(libName)
  load(strcat(directory "/StackedMom.il"))
  rfpInstallStackedMom(libName)
  load(strcat(directory "/GuardedStackedMom.il"))
  rfpInstallGuardedStackedMom(libName)
  t
)
