; SPDX-License-Identifier: MIT
; Run in a scratch library after installing all the cells.
; The test opens a new disposable layout, never an existing one.
procedure(rfpCheckGeometry(top cellName paramName paramType value shapes width height pins)
  let((inst cv box dx dy params)
    when(value params=list(list(paramName paramType value)))
    inst=dbCreateParamInstByMasterName(top top~>libName cellName "layout" nil
      0:0 "R0" 1 params)
    unless(inst error("Cannot instantiate %s\n" cellName))
    cv=inst~>master
    box=cv~>bBox
    unless(box && length(cv~>shapes)==shapes && length(cv~>terminals)==length(pins)
      error("Unexpected shape or terminal count for %s at %L\n" cellName params))
    dx=xCoord(upperRight(box))-xCoord(lowerLeft(box))
    dy=yCoord(upperRight(box))-yCoord(lowerLeft(box))
    unless(abs(dx-width)<0.0001 && abs(dy-height)<0.0001
      error("Unexpected bounding box for %s at %L: %L\n" cellName params box))
    when(exists(sh cv~>shapes sh~>layerName=="marker" || sh~>purpose=="error")
      error("Evaluation marker in %s at %L\n" cellName params))
    foreach(term cv~>terminals
      unless(member(term~>name pins) && term~>net && term~>pins
        error("Unexpected or unconnected terminal %s/%s\n" cellName term~>name)))
    printf("RFP_PASS %s %L width=%g height=%g\n" cellName params dx dy)
  )
)

procedure(rfpCheckCell(top cellName names pins paramType cases)
  let((cdf)
    cdf=cdfGetBaseCellCDF(ddGetObj(top~>libName cellName))
    unless(cdf && length(cdf~>parameters)==length(names)
      error("Unexpected CDF size for %s\n" cellName))
    foreach(name names
      unless(cdfFindParamByName(cdf name) error("Missing %s/%s\n" cellName name)))
    foreach(row cases
      rfpCheckGeometry(top cellName car(names) paramType car(row) cadr(row)
        caddr(row) cadddr(row) pins))
  )
)

procedure(rfpSmoke(libName testCell)
  let((top)
    unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
      error("Choose an existing test library.\n"))
    unless(stringp(testCell) && strlen(testCell)>0 && !ddGetObj(libName testCell)
      error("Choose an unused test cell name.\n"))
    top=dbOpenCellViewByType(libName testCell "layout" "maskLayout" "w")
    unless(top error("Cannot open a scratch layout.\n"))
    unwindProtect(
      progn(
        rfpCheckCell(top "RFP_Mom_v1"
          list("fingers_per_plate" "finger_gap" "finger_width" "finger_length" "plate_height")
          list("P1" "P2")
          "int" list(
            list(nil 16 7.6 3.2)
            list(1 8 1.2 3.2)
            list(400 806 639.6 3.2)
          ))
        rfpCheckCell(top "RFP_Dcpw_v1"
          list("L" "Wsig" "GapSig" "GroundExtension" "SigLayer" "GndLayer")
          list("P1" "P2" "P3" "P4" "GND_L" "GND_R")
          "float" list(
            list(nil 13 124 44)
            list(10.0 13 34 44)
            list(1000.0 13 1024 44)
          ))
        rfpCheckCell(top "RFP_Marchand_v1"
          list("MainLength" "MainLineWidth" "DifferentialLineWidth" "SignalVerticalGap" "LowerOpeningGap" "GroundSignalGap" "GroundWidth" "GroundLayer" "MainLayer" "LowerLayer")
          list("AVSSBL" "AVSSBR" "AVSSTL" "AVSSTR" "AVSS_REF_L" "AVSS_REF_R" "IN" "OPEN" "SL" "DiffN" "DiffP" "AVSS_REF_DIFF" "SR")
          "float" list(
            list(nil 20 548 58)
            list(50.0 20 98 58)
            list(1000.0 20 1048 58)
          ))
        rfpCheckCell(top "RFP_Lange_v1"
          list("SignalLineWidth" "InnerGap" "OuterInnerGap" "CoupledLength" "GroundWidth" "SignalGroundGap" "Q_P_Layer" "Diff_P_Layer" "Diff_N_Layer" "Q_N_Layer")
          list("Diff_N" "Diff_P" "I_N" "I_P" "Q_N" "Q_P" "ISO_N" "ISO_P" "AVSSL" "AVSSR")
          "float" list(
            list(nil 18 183 67)
            list(2.0 18 183 59)
            list(12.0 18 183 99)
          ))
        rfpCheckCell(top "RFP_Split4_v1"
          list("InnerW" "InnerH" "TaperRatio" "InnerPinGap" "InnerCoilGap" "OuterInnerGap" "OuterLineW" "OuterPinGap" "GroundGap" "GroundWidth" "M8LineW" "M8XOffset" "APLineW" "APXOffset")
          list("AVSS" "Outer_P1" "Outer_P2" "Inner_P1" "Inner_P2" "Inner_P1_M8" "Inner_P2_M8" "Inner_P7_AP" "Inner_P8_AP" "Inner_P3" "Inner_P4" "Inner_P3_M8" "Inner_P4_M8" "Inner_P5_AP" "Inner_P6_AP" "Inner_P5" "Inner_P6" "Inner_P5_M8" "Inner_P6_M8" "Inner_P3_AP" "Inner_P4_AP" "Inner_P7" "Inner_P8" "Inner_P7_M8" "Inner_P8_M8" "Inner_P1_AP" "Inner_P2_AP")
          "float" list(
            list(nil 96 120 166)
            list(20.0 96 102 166)
            list(400.0 96 482 166)
          ))
        rfpCheckCell(top "RFP_Split2_v1"
          list("OuterW" "OuterH" "TaperRatio" "InnerLineW" "SecondarySideGap" "SecondaryTopGap" "SecondaryBottomGap" "SecondaryVerticalGap" "OuterLineW" "PinGap" "OuterLayer" "UpperLayer" "LowerLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("Outer_P1" "Outer_P2" "CTP" "Inner_P1" "Inner_P2" "CTN_DOWN" "Inner_P3" "Inner_P4" "CTN_UP")
          "float" list(
            list(nil 24 94 74)
            list(20.0 24 44 74)
            list(400.0 24 424 74)
          ))
        rfpCheckCell(top "RFP_Split3_v1"
          list("InnerW" "InnerH" "TaperRatio" "InnerLineW" "InnerPinGap" "InnerCoilGap" "OuterInnerGap" "OuterLineW" "OuterPinGap" "OuterLayer" "Inner1Layer" "Inner2Layer" "Inner3Layer" "GroundGap" "GroundWidth" "GroundLayer")
          list("AVSS" "Outer_P1" "Outer_P2" "Inner_P1" "Inner_P2" "Inner_P3" "Inner_P4" "Inner_P5" "Inner_P6")
          "float" list(
            list(nil 33 120 144)
            list(20.0 33 102 144)
            list(400.0 33 482 144)
          ))
        rfpCheckCell(top "RFP_Fold1_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SecondaryInnerHeight" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "EnableSecondaryCoil" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("SEC_P" "SEC_N" "CTN" "PRI_P" "PRI_N" "CTP" "AVSS")
          "float" list(
            list(nil 21 144 144)
            list(28.0 21 124 144)
            list(500.0 21 596 144)
          ))
        rfpCheckCell(top "RFP_Fold3_v1"
          list("UnitWidth" "UnitHeight" "M9TopHeightRatio" "APHeightRatio" "M9SectionGap" "APXOffset" "APYOffset" "M9LineW" "APLineW" "PinSpacing" "PrimaryLineW" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing" "DebugDrawBBox")
          list("SEC_M9_BOT_P" "SEC_M9_BOT_N" "SEC_M9_TOP_P" "SEC_M9_TOP_N" "SEC_AP_P" "SEC_AP_N" "Outer_P1" "Outer_P2" "CT" "AVSS")
          "float" list(
            list(nil 34 124 145)
            list(20.0 34 124 145)
            list(400.0 34 504 145)
          ))
        rfpCheckCell(top "RFP_Fold4_v1"
          list("UnitWidth" "UnitHeight" "M9TopHeightRatio" "LowerSectionLayer" "UpperSectionLayer" "LowerSectionHeightRatio" "UpperSectionHeightRatio" "M9SectionGap" "LowerSectionXOffset" "LowerSectionYOffset" "UpperSectionXOffset" "UpperSectionYOffset" "M9LineW" "LowerSectionLineW" "UpperSectionLineW" "PinSpacing" "PrimaryLineW" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing" "DebugDrawBBox")
          list("SEC_M9_BOT_P" "SEC_M9_BOT_N" "SEC_M9_TOP_P" "SEC_M9_TOP_N" "SEC_LOWER_P" "SEC_LOWER_N" "SEC_UPPER_P" "SEC_UPPER_N" "Outer_P1" "Outer_P2" "AVSS")
          "float" list(
            list(nil 40 124 145)
            list(20.0 40 124 145)
            list(400.0 40 504 145)
          ))
        rfpCheckCell(top "RFP_Eight1_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SecondaryInnerHeight" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("PRI_TOP_P" "PRI_TOP_N" "PRI_BOT_P" "PRI_BOT_N" "CTP" "SEC_TOP_P" "SEC_TOP_N" "CTN_TOP" "SEC_BOT_P" "SEC_BOT_N" "CTN_BOT" "AVSS")
          "float" list(
            list(nil 34 144 204)
            list(28.0 34 124 204)
            list(500.0 34 596 204)
          ))
        rfpCheckCell(top "RFP_Eight2_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SecondaryInnerHeight" "SectionGap" "TaperRatio" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "CenterStrapW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "FlipInnerSection" "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("PRI_TOP_P" "PRI_TOP_N" "PRI_BOT_P" "PRI_BOT_N" "CTP" "SEC_TOP1_P" "SEC_TOP1_N" "CTN_TOP1" "SEC_BOT1_P" "SEC_BOT1_N" "CTN_BOT1" "SEC_TOP2_P" "SEC_TOP2_N" "CTN_TOP2" "SEC_BOT2_P" "SEC_BOT2_N" "CTN_BOT2" "AVSS")
          "float" list(
            list(nil 50 144 204)
            list(28.0 50 124 204)
            list(500.0 50 596 204)
          ))
        rfpCheckCell(top "RFP_Eight3_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SectionOuterWidth1" "SectionOuterWidth2" "SectionOuterWidth3" "SectionInnerHeight1" "SectionInnerHeight2" "SectionInnerHeight3" "FlipSection2" "FlipSection3" "SectionGap12" "SectionGap23" "SectionGap" "SectionLineW1" "SectionLineW2" "SectionLineW3" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "CenterStrapW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("PRI_TOP_P" "PRI_TOP_N" "PRI_BOT_P" "PRI_BOT_N" "CTP" "SEC_TOP1_P" "SEC_TOP1_N" "CTN_TOP1" "SEC_BOT1_P" "SEC_BOT1_N" "CTN_BOT1" "SEC_TOP2_P" "SEC_TOP2_N" "CTN_TOP2" "SEC_BOT2_P" "SEC_BOT2_N" "CTN_BOT2" "SEC_TOP3_P" "SEC_TOP3_N" "CTN_TOP3" "SEC_BOT3_P" "SEC_BOT3_N" "CTN_BOT3")
          "float" list(
            list(nil 60 56 86)
            list(28.0 60 40 86)
            list(500.0 60 508 86)
          ))
        rfpCheckCell(top "RFP_Rect4_v1"
          list("SecInnerW" "SecInnerH" "FineM9HRatio" "CoarseSelHRatio" "CoarseM9HRatio" "SelectableLayer" "SecLineW" "SecSpacing" "XOffset" "YOffset" "PriLineW" "OpenGap" "GroundGap" "GroundWidth" "GroundLayer" "DebugLabels")
          list("FineSmall_SEL_P1" "FineSmall_SEL_P2" "FineLarge_M9_P1" "FineLarge_M9_P2" "CoarseSmall_SEL_P1" "CoarseSmall_SEL_P2" "CoarseLarge_M9_P1" "CoarseLarge_M9_P2" "Outer_P1" "Outer_P2" "AVSS")
          "float" list(
            list(nil 50 142 194)
            list(20.0 50 124 194)
            list(400.0 50 504 194)
          ))
        printf("RFP_OK 14 cells, 42 geometry checks\n")
        t
      )
      dbClose(top)
    )
  )
)

; New API
; SPDX-License-Identifier: MIT
; Run in a scratch library after installing all the cells.
; The test opens a new disposable layout, never an existing one.
procedure(rfpCoreCheckGeometry(top cellName paramName paramType value shapes width height pins viaCount)
  let((inst cv box dx dy params)
    when(value params=list(list(paramName paramType value)))
    inst=dbCreateParamInstByMasterName(top top~>libName cellName "layout" nil
      0:0 "R0" 1 params)
    unless(inst error("Cannot instantiate %s\n" cellName))
    cv=inst~>master
    box=cv~>bBox
    unless(box && length(cv~>shapes)==shapes && length(cv~>terminals)==length(pins)
      error("Unexpected shape or terminal count for %s at %L\n" cellName params))
    dx=xCoord(upperRight(box))-xCoord(lowerLeft(box))
    dy=yCoord(upperRight(box))-yCoord(lowerLeft(box))
    unless(abs(dx-width)<0.0001 && abs(dy-height)<0.0001
      error("Unexpected bounding box for %s at %L: %L\n" cellName params box))
    when(exists(sh cv~>shapes sh~>layerName=="marker" || sh~>purpose=="error")
      error("Evaluation marker in %s at %L\n" cellName params))
    foreach(term cv~>terminals
      unless(member(term~>name pins) && term~>net && term~>pins
        error("Unexpected or unconnected terminal %s/%s\n" cellName term~>name)))
    unless(length(cv~>vias)==viaCount error("Via count mismatch in %s\n" cellName))
    printf("RFP_PASS %s %L width=%g height=%g\n" cellName params dx dy)
  )
)

procedure(rfpCoreCheckCell(top cellName names pins paramType cases)
  let((cdf)
    cdf=cdfGetBaseCellCDF(ddGetObj(top~>libName cellName))
    unless(cdf && length(cdf~>parameters)==length(names)
      error("Unexpected CDF size for %s\n" cellName))
    foreach(name names
      unless(cdfFindParamByName(cdf name) error("Missing %s/%s\n" cellName name)))
    foreach(row cases
      rfpCoreCheckGeometry(top cellName car(names) paramType car(row) cadr(row)
        caddr(row) cadddr(row) pins nth(4 row)))
  )
)

procedure(rfpSmokeCore(libName testCell)
  let((top)
    unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
      error("Choose an existing test library.\n"))
    unless(stringp(testCell) && strlen(testCell)>0 && !ddGetObj(libName testCell)
      error("Choose an unused test cell name.\n"))
    top=dbOpenCellViewByType(libName testCell "layout" "maskLayout" "w")
    unless(top error("Cannot open a scratch layout.\n"))
    unwindProtect(
      progn(
        rfpCoreCheckCell(top "RFP_MomCapacitor_v1"
          list("fingers_per_plate" "finger_gap" "finger_width" "finger_length" "plate_height")
          list("P1" "P2")
          "int" list(
            list(nil 16 7.6 3.2 0)
            list(1 8 1.2 3.2 0)
            list(400 806 639.6 3.2 0)
          ))
        rfpCoreCheckCell(top "RFP_DifferentialCPW_v1"
          list("L" "Wsig" "GapSig" "GroundExtension" "SigLayer" "GndLayer")
          list("P1" "P2" "P3" "P4" "GND_L" "GND_R")
          "float" list(
            list(nil 13 124 44 0)
            list(10.0 13 34 44 0)
            list(1000.0 13 1024 44 0)
          ))
        rfpCoreCheckCell(top "RFP_MarchandBalun_v1"
          list("MainLength" "MainLineWidth" "DifferentialLineWidth" "SignalVerticalGap" "LowerOpeningGap" "GroundSignalGap" "GroundWidth" "GroundLayer" "MainLayer" "LowerLayer")
          list("AVSSBL" "AVSSBR" "AVSSTL" "AVSSTR" "AVSS_REF_L" "AVSS_REF_R" "IN" "OPEN" "SL" "DiffN" "DiffP" "AVSS_REF_DIFF" "SR")
          "float" list(
            list(nil 20 548 58 0)
            list(50.0 20 98 58 0)
            list(1000.0 20 1048 58 0)
          ))
        rfpCoreCheckCell(top "RFP_DifferentialLange_v1"
          list("SignalLineWidth" "InnerGap" "OuterInnerGap" "CoupledLength" "GroundWidth" "SignalGroundGap" "Q_P_Layer" "Diff_P_Layer" "Diff_N_Layer" "Q_N_Layer")
          list("Diff_N" "Diff_P" "I_N" "I_P" "Q_N" "Q_P" "ISO_N" "ISO_P" "AVSSL" "AVSSR")
          "float" list(
            list(nil 18 183 67 0)
            list(2.0 18 183 59 0)
            list(12.0 18 183 99 0)
          ))
        rfpCoreCheckCell(top "RFP_SplitXfmr4Stacked_v1"
          list("InnerW" "InnerH" "TaperRatio" "InnerPinGap" "InnerCoilGap" "OuterInnerGap" "OuterLineW" "OuterPinGap" "GroundGap" "GroundWidth" "M8LineW" "M8XOffset" "APLineW" "APXOffset")
          list("AVSS" "Outer_P1" "Outer_P2" "Inner_P1" "Inner_P2" "Inner_P1_M8" "Inner_P2_M8" "Inner_P7_AP" "Inner_P8_AP" "Inner_P3" "Inner_P4" "Inner_P3_M8" "Inner_P4_M8" "Inner_P5_AP" "Inner_P6_AP" "Inner_P5" "Inner_P6" "Inner_P5_M8" "Inner_P6_M8" "Inner_P3_AP" "Inner_P4_AP" "Inner_P7" "Inner_P8" "Inner_P7_M8" "Inner_P8_M8" "Inner_P1_AP" "Inner_P2_AP")
          "float" list(
            list(nil 96 120 166 0)
            list(20.0 96 102 166 0)
            list(400.0 96 482 166 0)
          ))
        rfpCoreCheckCell(top "RFP_SplitXfmr2_v1"
          list("OuterW" "OuterH" "TaperRatio" "InnerLineW" "SecondarySideGap" "SecondaryTopGap" "SecondaryBottomGap" "SecondaryVerticalGap" "OuterLineW" "PinGap" "OuterLayer" "UpperLayer" "LowerLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("Outer_P1" "Outer_P2" "CTP" "Inner_P1" "Inner_P2" "CTN_DOWN" "Inner_P3" "Inner_P4" "CTN_UP")
          "float" list(
            list(nil 24 94 74 0)
            list(20.0 24 44 74 0)
            list(400.0 24 424 74 0)
          ))
        rfpCoreCheckCell(top "RFP_SplitXfmr3_v1"
          list("InnerW" "InnerH" "TaperRatio" "InnerLineW" "InnerPinGap" "InnerCoilGap" "OuterInnerGap" "OuterLineW" "OuterPinGap" "OuterLayer" "Inner1Layer" "Inner2Layer" "Inner3Layer" "GroundGap" "GroundWidth" "GroundLayer")
          list("AVSS" "Outer_P1" "Outer_P2" "Inner_P1" "Inner_P2" "Inner_P3" "Inner_P4" "Inner_P5" "Inner_P6")
          "float" list(
            list(nil 33 120 144 0)
            list(20.0 33 102 144 0)
            list(400.0 33 482 144 0)
          ))
        rfpCoreCheckCell(top "RFP_FoldedXfmr1_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SecondaryInnerHeight" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "EnableSecondaryCoil" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("SEC_P" "SEC_N" "CTN" "PRI_P" "PRI_N" "CTP" "AVSS")
          "float" list(
            list(nil 21 144 144 0)
            list(28.0 21 124 144 0)
            list(500.0 21 596 144 0)
          ))
        rfpCoreCheckCell(top "RFP_FoldedXfmr3_v1"
          list("UnitWidth" "UnitHeight" "M9TopHeightRatio" "APHeightRatio" "M9SectionGap" "APXOffset" "APYOffset" "M9LineW" "APLineW" "PinSpacing" "PrimaryLineW" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing" "DebugDrawBBox")
          list("SEC_M9_BOT_P" "SEC_M9_BOT_N" "SEC_M9_TOP_P" "SEC_M9_TOP_N" "SEC_AP_P" "SEC_AP_N" "Outer_P1" "Outer_P2" "CT" "AVSS")
          "float" list(
            list(nil 34 124 145 0)
            list(20.0 34 124 145 0)
            list(400.0 34 504 145 0)
          ))
        rfpCoreCheckCell(top "RFP_FoldedXfmr4_v1"
          list("UnitWidth" "UnitHeight" "M9TopHeightRatio" "LowerSectionLayer" "UpperSectionLayer" "LowerSectionHeightRatio" "UpperSectionHeightRatio" "M9SectionGap" "LowerSectionXOffset" "LowerSectionYOffset" "UpperSectionXOffset" "UpperSectionYOffset" "M9LineW" "LowerSectionLineW" "UpperSectionLineW" "PinSpacing" "PrimaryLineW" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing" "DebugDrawBBox")
          list("SEC_M9_BOT_P" "SEC_M9_BOT_N" "SEC_M9_TOP_P" "SEC_M9_TOP_N" "SEC_LOWER_P" "SEC_LOWER_N" "SEC_UPPER_P" "SEC_UPPER_N" "Outer_P1" "Outer_P2" "AVSS")
          "float" list(
            list(nil 40 124 145 0)
            list(20.0 40 124 145 0)
            list(400.0 40 504 145 0)
          ))
        rfpCoreCheckCell(top "RFP_Figure8Tuned1_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SecondaryInnerHeight" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("PRI_TOP_P" "PRI_TOP_N" "PRI_BOT_P" "PRI_BOT_N" "CTP" "SEC_TOP_P" "SEC_TOP_N" "CTN_TOP" "SEC_BOT_P" "SEC_BOT_N" "CTN_BOT" "AVSS")
          "float" list(
            list(nil 34 144 204 0)
            list(28.0 34 124 204 0)
            list(500.0 34 596 204 0)
          ))
        rfpCoreCheckCell(top "RFP_Figure8Tuned2_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SecondaryInnerHeight" "SectionGap" "TaperRatio" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "CenterStrapW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "FlipInnerSection" "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("PRI_TOP_P" "PRI_TOP_N" "PRI_BOT_P" "PRI_BOT_N" "CTP" "SEC_TOP1_P" "SEC_TOP1_N" "CTN_TOP1" "SEC_BOT1_P" "SEC_BOT1_N" "CTN_BOT1" "SEC_TOP2_P" "SEC_TOP2_N" "CTN_TOP2" "SEC_BOT2_P" "SEC_BOT2_N" "CTN_BOT2" "AVSS")
          "float" list(
            list(nil 50 144 204 0)
            list(28.0 50 124 204 0)
            list(500.0 50 596 204 0)
          ))
        rfpCoreCheckCell(top "RFP_Figure8Tuned3_v1"
          list("PrimaryInnerWidth" "PrimaryInnerHeight" "SecondaryWidth" "SecondaryWidthReference" "SectionOuterWidth1" "SectionOuterWidth2" "SectionOuterWidth3" "SectionInnerHeight1" "SectionInnerHeight2" "SectionInnerHeight3" "FlipSection2" "FlipSection3" "SectionGap12" "SectionGap23" "SectionGap" "SectionLineW1" "SectionLineW2" "SectionLineW3" "SecondaryLineW" "SecondarySideLineW" "PrimaryLineW" "CenterStrapW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer" "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
          list("PRI_TOP_P" "PRI_TOP_N" "PRI_BOT_P" "PRI_BOT_N" "CTP" "SEC_TOP1_P" "SEC_TOP1_N" "CTN_TOP1" "SEC_BOT1_P" "SEC_BOT1_N" "CTN_BOT1" "SEC_TOP2_P" "SEC_TOP2_N" "CTN_TOP2" "SEC_BOT2_P" "SEC_BOT2_N" "CTN_BOT2" "SEC_TOP3_P" "SEC_TOP3_N" "CTN_TOP3" "SEC_BOT3_P" "SEC_BOT3_N" "CTN_BOT3")
          "float" list(
            list(nil 60 56 86 0)
            list(28.0 60 40 86 0)
            list(500.0 60 508 86 0)
          ))
        rfpCoreCheckCell(top "RFP_RectangularTuned4_v1"
          list("SecInnerW" "SecInnerH" "FineM9HRatio" "CoarseSelHRatio" "CoarseM9HRatio" "SelectableLayer" "SecLineW" "SecSpacing" "XOffset" "YOffset" "PriLineW" "OpenGap" "GroundGap" "GroundWidth" "GroundLayer" "DebugLabels")
          list("FineSmall_SEL_P1" "FineSmall_SEL_P2" "FineLarge_M9_P1" "FineLarge_M9_P2" "CoarseSmall_SEL_P1" "CoarseSmall_SEL_P2" "CoarseLarge_M9_P1" "CoarseLarge_M9_P2" "Outer_P1" "Outer_P2" "AVSS")
          "float" list(
            list(nil 50 142 194 0)
            list(20.0 50 124 194 0)
            list(400.0 50 504 194 0)
          ))
        rfpCoreCheckCell(top "RFP_DiCADArray_v1"
          list("body_lineW" "body_layer" "body_gap" "m8_bar_gap_x" "top_extension" "n_sw" "m8_bar_len_x" "m8_bar_h_y" "m8_bar_gap_y" "ground_gap" "ground_width")
          list("P" "N" "SW_P<0>" "SW_N<0>" "SW_P<1>" "SW_N<1>" "SW_P<2>" "SW_N<2>" "SW_P<3>" "SW_N<3>" "SW_P<4>" "SW_N<4>" "SW_P<5>" "SW_N<5>" "SW_P<6>" "SW_N<6>" "SW_P<7>" "SW_N<7>" "SW_P<8>" "SW_N<8>" "SW_P<9>" "SW_N<9>" "SW_P<10>" "SW_N<10>" "AVSS")
          "float" list(
            list(nil 75 78 84.4 0)
            list(2.0 75 78 84.4 0)
            list(12.0 75 98 84.4 0)
          ))
        rfpCoreCheckCell(top "RFP_SplitXfmr4Layered_v1"
          list("InnerW" "InnerH" "TaperRatio" "InnerLineW" "InnerPinGap" "InnerCoilGap" "OuterInnerGap" "OuterLineW" "OuterPinGap" "OuterLayer" "Inner1Layer" "Inner2Layer" "Inner3Layer" "Inner4Layer" "GroundGap" "GroundWidth" "GroundLayer")
          list("AVSS" "Outer_P1" "Outer_P2" "Inner_P1" "Inner_P2" "Inner_P3" "Inner_P4" "Inner_P5" "Inner_P6" "Inner_P7" "Inner_P8")
          "float" list(
            list(nil 40 120 166 0)
            list(20.0 40 102 166 0)
            list(400.0 40 482 166 0)
          ))
        rfpCoreCheckCell(top "RFP_TiledXfmr_v1"
          list("pW" "pLayer2" "pLayer" "pH" "pWs" "pWt" "pWb" "pGap" "pFeed" "pWf" "pCt" "pWct" "g1N" "g1Layers" "g1Dx" "g1Y0" "g1Y1" "g1Taper" "g1Heights" "g1Ws" "g1Wt" "g1Sep" "g1Gap" "g1Flip" "g1GapX" "g2N" "g2Layers" "g2Dx" "g2Y0" "g2Y1" "g2Taper" "g2Heights" "g2Ws" "g2Wt" "g2Sep" "g2Gap" "g2Flip" "g2GapX" "g3N" "g3Layers" "g3Dx" "g3Y0" "g3Y1" "g3Taper" "g3Heights" "g3Ws" "g3Wt" "g3Sep" "g3Gap" "g3Flip" "g3GapX")
          list("PP" "PN" "PCT" "S1A" "S1B" "S2A" "S2B" "S3A" "S3B" "S4A" "S4B")
          "float" list(
            list(nil 39 56 126 0)
            list(32.0 39 48 126 0)
            list(100.0 39 116 126 0)
          ))
        printf("RFP_OK 17 core cells, 51 geometry checks\n")
        t
      )
      dbClose(top)
    )
  )
)

; SPDX-License-Identifier: MIT
; Run in a scratch library after installing all the cells.
; The test opens a new disposable layout, never an existing one.
procedure(rfpMappedCheckGeometry(top cellName paramName paramType value shapes width height pins viaCount)
  let((inst cv box dx dy params)
    when(value params=list(list(paramName paramType value)))
    inst=dbCreateParamInstByMasterName(top top~>libName cellName "layout" nil
      0:0 "R0" 1 params)
    unless(inst error("Cannot instantiate %s\n" cellName))
    cv=inst~>master
    box=cv~>bBox
    unless(box && length(cv~>shapes)==shapes && length(cv~>terminals)==length(pins)
      error("Unexpected shape or terminal count for %s at %L\n" cellName params))
    dx=xCoord(upperRight(box))-xCoord(lowerLeft(box))
    dy=yCoord(upperRight(box))-yCoord(lowerLeft(box))
    unless(abs(dx-width)<0.0001 && abs(dy-height)<0.0001
      error("Unexpected bounding box for %s at %L: %L\n" cellName params box))
    when(exists(sh cv~>shapes sh~>layerName=="marker" || sh~>purpose=="error")
      error("Evaluation marker in %s at %L\n" cellName params))
    foreach(term cv~>terminals
      unless(member(term~>name pins) && term~>net && term~>pins
        error("Unexpected or unconnected terminal %s/%s\n" cellName term~>name)))
    unless(length(cv~>vias)==viaCount error("Via count mismatch in %s\n" cellName))
    printf("RFP_PASS %s %L width=%g height=%g\n" cellName params dx dy)
  )
)

procedure(rfpMappedCheckCell(top cellName names pins paramType cases)
  let((cdf)
    cdf=cdfGetBaseCellCDF(ddGetObj(top~>libName cellName))
    unless(cdf && length(cdf~>parameters)==length(names)
      error("Unexpected CDF size for %s\n" cellName))
    foreach(name names
      unless(cdfFindParamByName(cdf name) error("Missing %s/%s\n" cellName name)))
    foreach(row cases
      rfpMappedCheckGeometry(top cellName car(names) paramType car(row) cadr(row)
        caddr(row) cadddr(row) pins nth(4 row)))
  )
)

procedure(rfpSmokeMapped(libName testCell)
  let((top)
    unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
      error("Choose an existing test library.\n"))
    unless(stringp(testCell) && strlen(testCell)>0 && !ddGetObj(libName testCell)
      error("Choose an unused test cell name.\n"))
    top=dbOpenCellViewByType(libName testCell "layout" "maskLayout" "w")
    unless(top error("Cannot open a scratch layout.\n"))
    unwindProtect(
      progn(
        rfpMappedCheckCell(top "RFP_OctagonalCT_v1"
          list("w" "nr" "rad" "spacing" "ctapw" "pinSize")
          list("TOP" "BOTTOM" "TAP")
          "float" list(
            list(nil 50 88 100 10)
            list(3.0 50 70 76.1 10)
            list(20.0 50 172 212 10)
          ))
        rfpMappedCheckCell(top "RFP_LangeCoupler_v1"
          list("LineWidth" "LineGap" "LineLength" "FingerCount" "GroundWidth" "GroundGap")
          list("P1" "P3" "P2" "P4" "AVSSL" "AVSSR")
          "float" list(
            list(nil 23 334 100 14)
            list(2.0 20 330 92 7)
            list(12.0 23 350 140 14)
          ))
        rfpMappedCheckCell(top "RFP_Figure8Switch_v1"
          list("InnerW" "InnerH" "LineW" "PinGap" "M8LineW" "M8PinSize" "GroundGap" "GroundWidth" "GroundLayer")
          list("AVSS" "P3" "P4" "P1" "P2" "CT" "SW1" "SW2" "SW3" "SW4")
          "float" list(
            list(nil 29 134 196 4)
            list(30.0 29 114 196 4)
            list(600.0 29 684 196 4)
          ))
        rfpMappedCheckCell(top "RFP_Figure8SideTuned4_v1"
          list("InnerW" "InnerH" "LineW" "PinGap" "SwitchLineW" "SwitchPinSize" "TaperRatio" "TuneLineW" "SecondarySectionYOffset" "PrimarySecondaryXOffset" "PrimarySecondaryOuterYOffset" "PrimarySecondaryCenterYOffset" "Secondary13Layer" "Secondary24Layer" "Secondary1Flip" "Secondary2Flip" "Secondary3Flip" "Secondary4Flip" "FlipAllSecondaries" "GroundGapX" "GroundGapY" "GroundWidth" "GroundLayer")
          list("AVSS" "P3" "P4" "P1" "P2" "CT" "SW3" "SW4" "SW1" "SW2" "CTR_BOT_TUNE_P1" "CTR_BOT_TUNE_P2" "CTR_BOT_TUNE_CT1" "CTR_TOP_TUNE_P1" "CTR_TOP_TUNE_P2" "CTR_TOP_TUNE_CT1" "LEFT_BOT_TUNE_P1" "LEFT_BOT_TUNE_P2" "RIGHT_BOT_TUNE_P1" "RIGHT_BOT_TUNE_P2" "LEFT_TOP_TUNE_P1" "LEFT_TOP_TUNE_P2" "RIGHT_TOP_TUNE_P1" "RIGHT_TOP_TUNE_P2" "CTR_BOT_TUNE_P3" "CTR_BOT_TUNE_P4" "CTR_BOT_TUNE_CT2" "CTR_TOP_TUNE_P3" "CTR_TOP_TUNE_P4" "CTR_TOP_TUNE_CT2" "LEFT_BOT_TUNE_P3" "LEFT_BOT_TUNE_P4" "RIGHT_BOT_TUNE_P3" "RIGHT_BOT_TUNE_P4" "LEFT_TOP_TUNE_P3" "LEFT_TOP_TUNE_P4" "RIGHT_TOP_TUNE_P3" "RIGHT_TOP_TUNE_P4" "CTR_BOT_TUNE_P5" "CTR_BOT_TUNE_P6" "CTR_BOT_TUNE_CT3" "CTR_TOP_TUNE_P5" "CTR_TOP_TUNE_P6" "CTR_TOP_TUNE_CT3" "LEFT_BOT_TUNE_P5" "LEFT_BOT_TUNE_P6" "RIGHT_BOT_TUNE_P5" "RIGHT_BOT_TUNE_P6" "LEFT_TOP_TUNE_P5" "LEFT_TOP_TUNE_P6" "RIGHT_TOP_TUNE_P5" "RIGHT_TOP_TUNE_P6" "CTR_BOT_TUNE_P7" "CTR_BOT_TUNE_P8" "CTR_BOT_TUNE_CT4" "CTR_TOP_TUNE_P7" "CTR_TOP_TUNE_P8" "CTR_TOP_TUNE_CT4" "LEFT_BOT_TUNE_P7" "LEFT_BOT_TUNE_P8" "RIGHT_BOT_TUNE_P7" "RIGHT_BOT_TUNE_P8" "LEFT_TOP_TUNE_P7" "LEFT_TOP_TUNE_P8" "RIGHT_TOP_TUNE_P7" "RIGHT_TOP_TUNE_P8")
          "float" list(
            list(nil 185 128 152 16)
            list(30.0 185 108 152 16)
            list(600.0 185 678 152 16)
          ))
        rfpMappedCheckCell(top "RFP_RectSideTuned4_v1"
          list("OuterW" "OuterH" "OuterLineW" "PinGap" "TaperRatio" "TuneLineW" "SecondarySectionYOffset" "PrimarySecondaryXOffset" "PrimarySecondaryBottomYOffset" "PrimarySecondaryTopYOffset" "Secondary13Layer" "Secondary24Layer" "Secondary1Flip" "Secondary2Flip" "Secondary3Flip" "Secondary4Flip" "FlipAllSecondaries" "GroundGapX" "GroundGapY" "GroundWidth" "GroundLayer")
          list("AVSS" "P1" "P2" "CT" "CTR_TUNE_P1" "CTR_TUNE_P2" "CTR_TUNE_CT1" "LEFT_TUNE_P1" "LEFT_TUNE_P2" "RIGHT_TUNE_P1" "RIGHT_TUNE_P2" "CTR_TUNE_P3" "CTR_TUNE_P4" "CTR_TUNE_CT2" "LEFT_TUNE_P3" "LEFT_TUNE_P4" "RIGHT_TUNE_P3" "RIGHT_TUNE_P4" "CTR_TUNE_P5" "CTR_TUNE_P6" "CTR_TUNE_CT3" "LEFT_TUNE_P5" "LEFT_TUNE_P6" "RIGHT_TUNE_P5" "RIGHT_TUNE_P6" "CTR_TUNE_P7" "CTR_TUNE_P8" "CTR_TUNE_CT4" "LEFT_TUNE_P7" "LEFT_TUNE_P8" "RIGHT_TUNE_P7" "RIGHT_TUNE_P8")
          "float" list(
            list(nil 93 128 112 8)
            list(20.0 93 104 112 8)
            list(400.0 93 484 112 8)
          ))
        rfpMappedCheckCell(top "RFP_StackedMom_v1"
          list("fingers_per_plate" "finger_gap" "finger_width" "finger_length" "plate_height" "start_metal" "stop_metal")
          list("PLUS" "MINUS")
          "int" list(
            list(nil 84 2.35 1.55 4)
            list(1 18 0.25 1.55 4)
            list(40 252 7.95 1.55 4)
          ))
        rfpMappedCheckCell(top "RFP_GuardedStackedMom_v1"
          list("fingers_per_plate" "finger_gap" "finger_width" "finger_length" "plate_height" "cfmom_plate_height" "cfmom_finger_gap" "cfmom_finger_width" "cfmom_vertical_plate_gap" "cfmom_bottom_metal" "ground_gap" "ground_width" "ground_layer")
          list("P1" "P2" "AVSS")
          "int" list(
            list(nil 489 79.6 76.4 12)
            list(1 97 73.2 76.4 12)
            list(40 3919 135.6 76.4 12)
          ))
        printf("RFP_OK 7 mapped cells, 21 geometry checks\n")
        t
      )
      dbClose(top)
    )
  )
)
