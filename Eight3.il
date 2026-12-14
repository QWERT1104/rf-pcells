; SPDX-License-Identifier: MIT
; Figure-eight primary with three secondaries per lobe and per-section width controls.
; Call rfpInstallFigure8Tuned3("YourScratchLib") to create RFP_Figure8Tuned3_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpEight3V1Callback()
  "let((grid minOuterWidth)
      grid = 200.0
      cdfgData->SectionLineW1->value = if(cdfgData->SectionLineW1->value<=0.0 then 0.0 else pcRound(max(2.0 min(10.0 cdfgData->SectionLineW1->value))*grid)/grid)
      cdfgData->SectionLineW2->value = if(cdfgData->SectionLineW2->value<=0.0 then 0.0 else pcRound(max(2.0 min(10.0 cdfgData->SectionLineW2->value))*grid)/grid)
      cdfgData->SectionLineW3->value = if(cdfgData->SectionLineW3->value<=0.0 then 0.0 else pcRound(max(2.0 min(10.0 cdfgData->SectionLineW3->value))*grid)/grid)
      cdfgData->SectionInnerHeight1->value = pcRound(max(1.0 min(400.0 cdfgData->SectionInnerHeight1->value))*grid)/grid
      cdfgData->SectionInnerHeight2->value = pcRound(max(1.0 min(400.0 cdfgData->SectionInnerHeight2->value))*grid)/grid
      cdfgData->SectionInnerHeight3->value = pcRound(max(1.0 min(400.0 cdfgData->SectionInnerHeight3->value))*grid)/grid
      cdfgData->SectionOuterWidth1->value = if(cdfgData->SectionOuterWidth1->value<=0.0 then 0.0 else pcRound(max(10.0+2.0*max(2.0 min(10.0 cdfgData->SecondarySideLineW->value)) min(400.0 cdfgData->SectionOuterWidth1->value))*grid)/grid)
      cdfgData->SectionOuterWidth2->value = if(cdfgData->SectionOuterWidth2->value<=0.0 then 0.0 else pcRound(max(10.0+2.0*max(2.0 min(10.0 cdfgData->SecondarySideLineW->value)) min(400.0 cdfgData->SectionOuterWidth2->value))*grid)/grid)
      cdfgData->SectionOuterWidth3->value = if(cdfgData->SectionOuterWidth3->value<=0.0 then 0.0 else pcRound(max(10.0+2.0*max(2.0 min(10.0 cdfgData->SecondarySideLineW->value)) min(400.0 cdfgData->SectionOuterWidth3->value))*grid)/grid)
      cdfgData->SectionGap12->value = if(cdfgData->SectionGap12->value<=0.0 then 0.0 else pcRound(max(1.0 min(20.0 cdfgData->SectionGap12->value))*grid)/grid)
      cdfgData->SectionGap23->value = if(cdfgData->SectionGap23->value<=0.0 then 0.0 else pcRound(max(1.0 min(20.0 cdfgData->SectionGap23->value))*grid)/grid)
      cdfgData->SectionGap->value = pcRound(max(1.0 min(20.0 cdfgData->SectionGap->value))*200.0)/200.0
      cdfgData->PrimaryInnerWidth->value = max(28.0 min(500.0 cdfgData->PrimaryInnerWidth->value))
      cdfgData->PrimaryInnerHeight->value = max(28.0 min(500.0 cdfgData->PrimaryInnerHeight->value))
      cdfgData->SecondaryWidth->value = max(10.0 min(400.0 cdfgData->SecondaryWidth->value))
      cdfgData->SecondaryLineW->value = max(2.0 min(10.0 cdfgData->SecondaryLineW->value))
      cdfgData->SecondarySideLineW->value = max(2.0 min(10.0 cdfgData->SecondarySideLineW->value))
      when(equal(cdfgData->SecondaryWidthReference->value \"Outer\")
        minOuterWidth = 10.0 + 2.0 * cdfgData->SecondarySideLineW->value
        cdfgData->SecondaryWidth->value = max(minOuterWidth cdfgData->SecondaryWidth->value)
      )
      cdfgData->PrimaryLineW->value = max(2.0 min(24.0 cdfgData->PrimaryLineW->value))
      cdfgData->CenterStrapW->value = if(cdfgData->CenterStrapW->value<=0.0 then 0.0 else max(2.0 min(24.0 cdfgData->CenterStrapW->value)))
      cdfgData->SecondaryCenterYOffset->value = max(-400.0 min(400.0 cdfgData->SecondaryCenterYOffset->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))
      cdfgData->PrimaryInnerWidth->value = pcRound(cdfgData->PrimaryInnerWidth->value * grid) / grid
      cdfgData->PrimaryInnerHeight->value = pcRound(cdfgData->PrimaryInnerHeight->value * grid) / grid
      cdfgData->SecondaryWidth->value = pcRound(cdfgData->SecondaryWidth->value * grid) / grid
      cdfgData->SecondaryLineW->value = pcRound(cdfgData->SecondaryLineW->value * grid) / grid
      cdfgData->SecondarySideLineW->value = pcRound(cdfgData->SecondarySideLineW->value * grid) / grid
      cdfgData->PrimaryLineW->value = pcRound(cdfgData->PrimaryLineW->value * grid) / grid
      cdfgData->CenterStrapW->value = pcRound(cdfgData->CenterStrapW->value * grid) / grid
      cdfgData->SecondaryCenterYOffset->value = pcRound(cdfgData->SecondaryCenterYOffset->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    )"
)

procedure(RfpEight3V1CreateCdf(libName cellName)
  let((cell cdf cb old p layerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list(
        "SectionLineW1" "SectionLineW2" "SectionLineW3" "SectionOuterWidth1" "SectionOuterWidth2" "SectionOuterWidth3" "SectionGap12" "SectionGap23" "SectionGap" "SectionInnerHeight1" "SectionInnerHeight2" "SectionInnerHeight3" "FlipSection2" "FlipSection3" "PrimaryInnerWidth" "PrimaryInnerHeight"
        "SecondaryWidth" "SecondaryWidthReference"
        "SecondaryLineW" "SecondarySideLineW"
        "PrimaryLineW" "CenterStrapW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom"
        "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer"
        "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
      old = cdfFindParamByName(cdf paramName)
      when(old cdfDeleteParam(old))
    )
    cb = RfpEight3V1Callback()
    layerChoices = list("M8" "M9" "AP")

    p=cdfCreateParam(cdf ?name "SectionLineW1" ?prompt "Section 1 horizontal linewidth (0 inherits SecondaryLineW)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=10.0
    p=cdfCreateParam(cdf ?name "SectionLineW2" ?prompt "Section 2 horizontal linewidth (0 inherits SecondaryLineW)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=10.0
    p=cdfCreateParam(cdf ?name "SectionLineW3" ?prompt "Section 3 horizontal linewidth (0 inherits SecondaryLineW)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=10.0
    p=cdfCreateParam(cdf ?name "SectionOuterWidth1" ?prompt "Section 1 outer width (0 inherits common width)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "SectionOuterWidth2" ?prompt "Section 2 outer width (0 inherits common width)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "SectionOuterWidth3" ?prompt "Section 3 outer width (0 inherits common width)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "SectionGap12" ?prompt "Section 12 metal gap (0 inherits SectionGap)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "SectionGap23" ?prompt "Section 23 metal gap (0 inherits SectionGap)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "SectionGap" ?prompt "Gap Between Three Secondary Sections" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "SectionInnerHeight1" ?prompt "Secondary section 1 internal height" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "SectionInnerHeight2" ?prompt "Secondary section 2 internal height" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "SectionInnerHeight3" ?prompt "Secondary section 3 internal height" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=400.0
    p = cdfCreateParam(cdf ?name "PrimaryInnerWidth" ?prompt "Primary Per-Lobe Internal Width (X)" ?type "float" ?defValue 48.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 28.0
    p~>maxValue = 500.0
    p = cdfCreateParam(cdf ?name "PrimaryInnerHeight" ?prompt "Primary Per-Lobe Internal Height (Y)" ?type "float" ?defValue 38.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 28.0
    p~>maxValue = 500.0
    p = cdfCreateParam(cdf ?name "SecondaryWidth" ?prompt "Secondary Horizontal Reference Width" ?type "float" ?defValue 40.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "SecondaryWidthReference" ?prompt "Secondary Width Reference" ?type "cyclic" ?defValue "Outer" ?choices list("Inner" "Outer") ?callback cb)
    p = cdfCreateParam(cdf ?name "SecondaryLineW" ?prompt "Secondary Top/Bottom Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "SecondarySideLineW" ?prompt "Secondary Left/Right Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "PrimaryLineW" ?prompt "Outer Primary Line Width" ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "CenterStrapW" ?prompt "Shared Center Strap Width (0 follows Primary)" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=24.0
    p = cdfCreateParam(cdf ?name "SecondaryCenterYOffset" ?prompt "Mirrored Secondary Offset from Each Lobe Center" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "FlipSection2" ?prompt "Invert section 2 opening relative to global flip" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "FlipSection3" ?prompt "Invert section 3 opening relative to global flip" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "FlipSecondaryTopBottom" ?prompt "Flip Both Secondaries Toward/Away from Center" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "EnableSecondaryCoils" ?prompt "Enable Six Mirrored Secondary Coils" ?type "boolean" ?defValue t)
    cdfCreateParam(cdf ?name "SecondaryLayer" ?prompt "Secondary Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "PrimaryLayer" ?prompt "Primary Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    p = cdfCreateParam(cdf ?name "GroundGap" ?prompt "Ground Ring Gap" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "Ground Ring Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "EnableGroundRing" ?prompt "Enable Ground Ring" ?type "boolean" ?defValue nil)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallFigure8Tuned3(libName)
  RfpEight3V1Install(libName "RFP_Figure8Tuned3_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallEight3(libName)
  RfpEight3V1Install(libName "RFP_Eight3_v1")
)

procedure(RfpEight3V1Install(libName cellName)
  let((lib)
    unless(stringp(libName) && strlen(libName) > 0
      error("Specify an existing writable library name.\n")
    )
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName)
    )

    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (PrimaryInnerWidth float 48.0)
        (PrimaryInnerHeight float 38.0)
        (SecondaryWidth float 40.0)
        (SecondaryWidthReference string "Outer")
        (SectionOuterWidth1 float 0.0)
        (SectionOuterWidth2 float 0.0)
        (SectionOuterWidth3 float 0.0)
        (SectionInnerHeight1 float 6.0)
        (SectionInnerHeight2 float 6.0)
        (SectionInnerHeight3 float 6.0)
        (FlipSection2 "boolean" nil)
        (FlipSection3 "boolean" nil)
        (SectionGap12 float 0.0)
        (SectionGap23 float 0.0)
        (SectionGap float 2.0)
        (SectionLineW1 float 0.0)
        (SectionLineW2 float 0.0)
        (SectionLineW3 float 0.0)
        (SecondaryLineW float 2.0)
        (SecondarySideLineW float 2.0)
        (PrimaryLineW float 4.0)
        (CenterStrapW float 2.0)
        (SecondaryCenterYOffset float 0.0)
        (FlipSecondaryTopBottom "boolean" nil)
        (EnableSecondaryCoils "boolean" t)
        (SecondaryLayer string "M9")
        (PrimaryLayer string "M9")
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing "boolean" nil)
      )
      prog(()
        unless(isCallable('RfpEight3V1Snap)
          procedure(RfpEight3V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )
        unless(isCallable('RfpEight3V1ClampRound)
          procedure(RfpEight3V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpEight3V1Snap(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpEight3V1LayerOrDefault)
          procedure(RfpEight3V1LayerOrDefault(value default)
            if(member(value list("M8" "M9" "AP")) then value else default)
          )
        )
        unless(isCallable('RfpEight3V1CreateRect)
          procedure(RfpEight3V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpEight3V1Snap(min(x0 x1)) RfpEight3V1Snap(min(y0 y1)))
                   list(RfpEight3V1Snap(max(x0 x1)) RfpEight3V1Snap(max(y0 y1)))))
          )
        )
        unless(isCallable('RfpEight3V1CreatePin)
          procedure(RfpEight3V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpEight3V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net errset(fig~>net = net t))
              list(net term fig)
            )
          )
        )
        unless(isCallable('RfpEight3V1DrawOpenLoop)
          procedure(RfpEight3V1DrawOpenLoop(cv layer outerLeft outerBottom outerRight outerTop sideLineW horizontalLineW pinGap openTop termP termN)
            let((center leftGap rightGap pinSize pinY0 pinY1)
              pinSize = 2.0
              center = RfpEight3V1Snap((outerLeft + outerRight) / 2.0)
              leftGap = RfpEight3V1Snap(center - pinGap / 2.0)
              rightGap = RfpEight3V1Snap(center + pinGap / 2.0)
              RfpEight3V1CreateRect(cv list(layer "drawing") outerLeft outerBottom (outerLeft + sideLineW) outerTop)
              RfpEight3V1CreateRect(cv list(layer "drawing") (outerRight - sideLineW) outerBottom outerRight outerTop)
              if(openTop then
                RfpEight3V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight (outerBottom + horizontalLineW))
                RfpEight3V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - horizontalLineW) leftGap outerTop)
                RfpEight3V1CreateRect(cv list(layer "drawing") rightGap (outerTop - horizontalLineW) outerRight outerTop)
                pinY0 = RfpEight3V1Snap(outerTop - horizontalLineW + max(0.0 (horizontalLineW - pinSize) / 2.0))
              else
                RfpEight3V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - horizontalLineW) outerRight outerTop)
                RfpEight3V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap (outerBottom + horizontalLineW))
                RfpEight3V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight (outerBottom + horizontalLineW))
                pinY0 = (0.0 - RfpEight3V1Snap((0.0 - outerBottom) - horizontalLineW + max(0.0 (horizontalLineW - pinSize) / 2.0))) - pinSize
              )
              pinY1 = RfpEight3V1Snap(pinY0 + pinSize)
              RfpEight3V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
              RfpEight3V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
            )
          )
        )
        unless(isCallable('RfpEight3V1CreateCtPin)
          procedure(RfpEight3V1CreateCtPin(cv termName layer outerLeft outerBottom outerRight outerTop lineW openTop)
            let((centerX y0)
              centerX = RfpEight3V1Snap((outerLeft + outerRight) / 2.0)
              if(openTop then
                y0 = (0.0 - RfpEight3V1Snap((0.0 - outerBottom) - lineW + max(0.0 (lineW - 2.0) / 2.0))) - 2.0
              else
                y0 = RfpEight3V1Snap(outerTop - lineW + max(0.0 (lineW - 2.0) / 2.0))
              )
              RfpEight3V1CreatePin(cv termName layer (centerX - 1.0) y0 (centerX + 1.0) (y0 + 2.0))
            )
          )
        )

        let((primaryInnerWidth primaryInnerHeight secondaryWidth secondaryWidthReference
              sectionGap gap12 gap23 ih1 ih2 ih3 secHeights cursor y0 y1 j suffix secFlip flipFlags secWidths secWidth secLineWs secLineW lw1 lw2 lw3
              secondaryInnerWidth secondaryOuterWidth secondaryInnerHeight
              secondaryLineW secondarySideLineW primaryLineW centerStrapW secondaryCenterYOffset
              minOuterWidth flipSecondary enableSecondary secLayer primaryLayer
              groundGap groundWidth groundLayer enableGround pinGap pinSize
              innerLeft innerRight outerLeft outerRight centerHalf
              topInnerBottom topInnerTop bottomInnerBottom bottomInnerTop
              outerBottom outerTop leftGap rightGap topPinY0 topPinY1
              bottomPinY0 bottomPinY1 ctY0
              secInnerHalfW secOuterHalfW secInnerHalfH secOuterHalfH
              topLobeCenter topSecCenter bottomSecCenter
              topSecLeft topSecRight topSecBottom topSecTop
              bottomSecLeft bottomSecRight bottomSecBottom bottomSecTop
              topOpenTop bottomOpenTop
              groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop
              groundOuterLeft groundOuterRight groundOuterBottom groundOuterTop
              avssCx avssBottomCy avssTopCy avssNet avssTerm avssBottomFig avssTopFig)
          primaryInnerWidth = RfpEight3V1ClampRound(PrimaryInnerWidth 48.0 28.0 500.0)
          primaryInnerHeight = RfpEight3V1ClampRound(PrimaryInnerHeight 48.0 28.0 500.0)
          secondaryWidth = RfpEight3V1ClampRound(SecondaryWidth 40.0 10.0 400.0)
          secondaryWidthReference = if(member(SecondaryWidthReference list("Inner" "Outer")) then SecondaryWidthReference else "Inner")
          ih1=RfpEight3V1ClampRound(SectionInnerHeight1 6.0 1.0 400.0)
          ih2=RfpEight3V1ClampRound(SectionInnerHeight2 6.0 1.0 400.0)
          ih3=RfpEight3V1ClampRound(SectionInnerHeight3 6.0 1.0 400.0)
          secondaryInnerHeight=ih1+ih2+ih3
          sectionGap=RfpEight3V1ClampRound(SectionGap 2.0 1.0 20.0)
          gap12=if(SectionGap12<=0.0 then sectionGap else RfpEight3V1ClampRound(SectionGap12 0.0 1.0 20.0))
          gap23=if(SectionGap23<=0.0 then sectionGap else RfpEight3V1ClampRound(SectionGap23 0.0 1.0 20.0))
          secondaryLineW = RfpEight3V1ClampRound(SecondaryLineW 2.0 2.0 10.0)
          lw1=if(SectionLineW1<=0.0 then secondaryLineW else RfpEight3V1ClampRound(SectionLineW1 0.0 2.0 10.0))
          lw2=if(SectionLineW2<=0.0 then secondaryLineW else RfpEight3V1ClampRound(SectionLineW2 0.0 2.0 10.0))
          lw3=if(SectionLineW3<=0.0 then secondaryLineW else RfpEight3V1ClampRound(SectionLineW3 0.0 2.0 10.0))
          secLineWs=list(lw1 lw2 lw3)
          secondarySideLineW = RfpEight3V1ClampRound(SecondarySideLineW 2.0 2.0 10.0)
          if(equal(secondaryWidthReference "Outer") then
            minOuterWidth = RfpEight3V1Snap(10.0 + 2.0 * secondarySideLineW)
            secondaryOuterWidth = max(secondaryWidth minOuterWidth)
            secondaryInnerWidth = RfpEight3V1Snap(secondaryOuterWidth - 2.0 * secondarySideLineW)
          else
            secondaryInnerWidth = secondaryWidth
            secondaryOuterWidth = RfpEight3V1Snap(secondaryInnerWidth + 2.0 * secondarySideLineW)
          )
          primaryLineW = RfpEight3V1ClampRound(PrimaryLineW 12.0 2.0 24.0)
          centerStrapW = if(CenterStrapW<=0.0 then primaryLineW else RfpEight3V1ClampRound(CenterStrapW 0.0 2.0 24.0))
          secondaryCenterYOffset = RfpEight3V1ClampRound(SecondaryCenterYOffset 0.0 -400.0 400.0)
          flipSecondary = if(FlipSecondaryTopBottom == t then t else nil)
          enableSecondary = if(EnableSecondaryCoils == nil then nil else t)
          secLayer = RfpEight3V1LayerOrDefault(SecondaryLayer "M9")
          primaryLayer = RfpEight3V1LayerOrDefault(PrimaryLayer "M9")
          groundGap = RfpEight3V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpEight3V1ClampRound(GroundWidth 12.0 12.0 24.0)
          groundLayer = RfpEight3V1LayerOrDefault(GroundLayer "M9")
          enableGround = if(EnableGroundRing == nil then nil else t)
          pinGap = 2.0
          pinSize = 2.0

          innerLeft = RfpEight3V1Snap(0.0 - primaryInnerWidth / 2.0)
          innerRight = RfpEight3V1Snap(primaryInnerWidth / 2.0)
          outerLeft = RfpEight3V1Snap(innerLeft - primaryLineW)
          outerRight = RfpEight3V1Snap(innerRight + primaryLineW)
          centerHalf = RfpEight3V1Snap(centerStrapW / 2.0)
          topInnerBottom = centerHalf
          topInnerTop = RfpEight3V1Snap(centerHalf + primaryInnerHeight)
          bottomInnerTop = 0.0 - centerHalf
          bottomInnerBottom = RfpEight3V1Snap(bottomInnerTop - primaryInnerHeight)
          outerTop = RfpEight3V1Snap(topInnerTop + primaryLineW)
          outerBottom = 0.0 - outerTop
          leftGap = 0.0 - pinGap / 2.0
          rightGap = pinGap / 2.0

          ; Primary figure-eight: two side rails, one shared center strap, and
          ; mirrored split outer rails. The center strap is intentionally one
          ; rectangle of thickness centerStrapW, never two overlapping rails.
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft outerBottom innerLeft outerTop)
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") innerRight outerBottom outerRight outerTop)
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft (0.0-centerHalf) outerRight centerHalf)
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft topInnerTop leftGap outerTop)
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") rightGap topInnerTop outerRight outerTop)
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft outerBottom leftGap bottomInnerBottom)
          RfpEight3V1CreateRect(pcCellView list(primaryLayer "drawing") rightGap outerBottom outerRight bottomInnerBottom)

          topPinY0 = RfpEight3V1Snap(topInnerTop + max(0.0 (primaryLineW-pinSize)/2.0))
          topPinY1 = RfpEight3V1Snap(topPinY0 + pinSize)
          bottomPinY0 = RfpEight3V1Snap(outerBottom + max(0.0 (primaryLineW-pinSize)/2.0))
          bottomPinY1 = RfpEight3V1Snap(bottomPinY0 + pinSize)
          RfpEight3V1CreatePin(pcCellView "PRI_TOP_P" primaryLayer (leftGap-pinSize) topPinY0 leftGap topPinY1)
          RfpEight3V1CreatePin(pcCellView "PRI_TOP_N" primaryLayer rightGap topPinY0 (rightGap+pinSize) topPinY1)
          RfpEight3V1CreatePin(pcCellView "PRI_BOT_P" primaryLayer (leftGap-pinSize) bottomPinY0 leftGap bottomPinY1)
          RfpEight3V1CreatePin(pcCellView "PRI_BOT_N" primaryLayer rightGap bottomPinY0 (rightGap+pinSize) bottomPinY1)
          ctY0 = 0.0 - 1.0
          RfpEight3V1CreatePin(pcCellView "CTP" primaryLayer -1.0 ctY0 1.0 (ctY0+2.0))

          ; Three independent sections per lobe, SIX physical coils in total.
          secWidths=list(SectionOuterWidth1 SectionOuterWidth2 SectionOuterWidth3)
          secHeights=list(ih1+2.0*lw1 ih2+2.0*lw2 ih3+2.0*lw3)
          flipFlags=list(flipSecondary if(FlipSection2 then !flipSecondary else flipSecondary) if(FlipSection3 then !flipSecondary else flipSecondary))
          topLobeCenter=RfpEight3V1Snap((topInnerBottom+topInnerTop)/2.0)
          topSecCenter=RfpEight3V1Snap(topLobeCenter+secondaryCenterYOffset)
          ; Start at the OUTSIDE of the upper lobe, then walk toward the shared strap.
          cursor=topSecCenter+(secondaryInnerHeight+2.0*(lw1+lw2+lw3)+gap12+gap23)/2.0
          j=0
          when(enableSecondary
            foreach(height secHeights
              j=j+1 suffix=sprintf(nil "%d" j) secFlip=nth(j-1 flipFlags)
              secLineW=nth(j-1 secLineWs)
              secWidth=nth(j-1 secWidths)
              secWidth=if(secWidth<=0.0 then secondaryOuterWidth else RfpEight3V1ClampRound(secWidth 0.0 (10.0+2.0*secondarySideLineW) 400.0))
              y1=RfpEight3V1Snap(cursor) y0=RfpEight3V1Snap(cursor-height)
              RfpEight3V1DrawOpenLoop(pcCellView secLayer (-secWidth/2.0) y0 (secWidth/2.0) y1
                secondarySideLineW secLineW pinGap if(secFlip then nil else t) strcat("SEC_TOP" suffix "_P") strcat("SEC_TOP" suffix "_N"))
              RfpEight3V1CreateCtPin(pcCellView strcat("CTN_TOP" suffix) secLayer (-secWidth/2.0) y0 (secWidth/2.0) y1 secLineW if(secFlip then nil else t))
              RfpEight3V1DrawOpenLoop(pcCellView secLayer (-secWidth/2.0) (-y1) (secWidth/2.0) (-y0)
                secondarySideLineW secLineW pinGap if(secFlip then t else nil) strcat("SEC_BOT" suffix "_P") strcat("SEC_BOT" suffix "_N"))
              RfpEight3V1CreateCtPin(pcCellView strcat("CTN_BOT" suffix) secLayer (-secWidth/2.0) (-y1) (secWidth/2.0) (-y0) secLineW if(secFlip then t else nil))
              cursor=y0 - if(j==1 then gap12 else gap23)
            )
          )

          when(enableGround
            groundInnerLeft = RfpEight3V1Snap(outerLeft - groundGap)
            groundInnerRight = RfpEight3V1Snap(outerRight + groundGap)
            groundInnerBottom = RfpEight3V1Snap(outerBottom - groundGap)
            groundInnerTop = RfpEight3V1Snap(outerTop + groundGap)
            groundOuterLeft = RfpEight3V1Snap(groundInnerLeft - groundWidth)
            groundOuterRight = RfpEight3V1Snap(groundInnerRight + groundWidth)
            groundOuterBottom = RfpEight3V1Snap(groundInnerBottom - groundWidth)
            groundOuterTop = RfpEight3V1Snap(groundInnerTop + groundWidth)
            RfpEight3V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
            RfpEight3V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
            RfpEight3V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
            RfpEight3V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
            avssCx = 0.0
            avssBottomCy = RfpEight3V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
            avssTopCy = 0.0 - avssBottomCy
            avssNet = dbCreateNet(pcCellView "AVSS")
            avssTerm = dbCreateTerm(avssNet "AVSS" "inputOutput")
            avssBottomFig = RfpEight3V1CreateRect(pcCellView list(groundLayer "pin")
              (avssCx-1.0) (avssBottomCy-1.0) (avssCx+1.0) (avssBottomCy+1.0))
            avssTopFig = RfpEight3V1CreateRect(pcCellView list(groundLayer "pin")
              (avssCx-1.0) (avssTopCy-1.0) (avssCx+1.0) (avssTopCy+1.0))
            dbCreatePin(avssNet avssBottomFig)
            dbCreatePin(avssNet avssTopFig)
            when(avssBottomFig && avssNet errset(avssBottomFig~>net = avssNet t))
            when(avssTopFig && avssNet errset(avssTopFig~>net = avssNet t))
          )
        )
      )
    )
    RfpEight3V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
