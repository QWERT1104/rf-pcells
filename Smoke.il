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
