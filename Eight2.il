; SPDX-License-Identifier: MIT
; Figure-eight primary with two secondaries per lobe and a reversible inner section.
; Call rfpInstallFigure8Tuned2("YourScratchLib") to create RFP_Figure8Tuned2_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpEight2V1Callback()
  "let((grid minOuterWidth)
      grid = 200.0
      cdfgData->SectionGap->value = pcRound(max(1.0 min(20.0 cdfgData->SectionGap->value))*200.0)/200.0
      cdfgData->TaperRatio->value = pcRound(max(0.2 min(5.0 cdfgData->TaperRatio->value))*200.0)/200.0
      cdfgData->PrimaryInnerWidth->value = max(28.0 min(500.0 cdfgData->PrimaryInnerWidth->value))
      cdfgData->PrimaryInnerHeight->value = max(28.0 min(500.0 cdfgData->PrimaryInnerHeight->value))
      cdfgData->SecondaryWidth->value = max(10.0 min(400.0 cdfgData->SecondaryWidth->value))
      cdfgData->SecondaryInnerHeight->value = max(2.0 min(400.0 cdfgData->SecondaryInnerHeight->value))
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
      cdfgData->SecondaryInnerHeight->value = pcRound(cdfgData->SecondaryInnerHeight->value * grid) / grid
      cdfgData->SecondaryLineW->value = pcRound(cdfgData->SecondaryLineW->value * grid) / grid
      cdfgData->SecondarySideLineW->value = pcRound(cdfgData->SecondarySideLineW->value * grid) / grid
      cdfgData->PrimaryLineW->value = pcRound(cdfgData->PrimaryLineW->value * grid) / grid
      cdfgData->CenterStrapW->value = pcRound(cdfgData->CenterStrapW->value * grid) / grid
      cdfgData->SecondaryCenterYOffset->value = pcRound(cdfgData->SecondaryCenterYOffset->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    )"
)

procedure(RfpEight2V1CreateCdf(libName cellName)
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
        "SectionGap" "TaperRatio" "PrimaryInnerWidth" "PrimaryInnerHeight"
        "SecondaryWidth" "SecondaryWidthReference"
        "SecondaryInnerHeight" "SecondaryLineW" "SecondarySideLineW"
        "PrimaryLineW" "CenterStrapW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom" "FlipInnerSection"
        "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer"
        "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
      old = cdfFindParamByName(cdf paramName)
      when(old cdfDeleteParam(old))
    )
    cb = RfpEight2V1Callback()
    layerChoices = list("M8" "M9" "AP")

    p=cdfCreateParam(cdf ?name "SectionGap" ?prompt "Gap Between Two Secondary Sections" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "TaperRatio" ?prompt "Center/Outer Internal Height Ratio" ?type "float" ?defValue 1.0 ?callback cb)
    p~>minValue=0.2 p~>maxValue=5.0
    p = cdfCreateParam(cdf ?name "PrimaryInnerWidth" ?prompt "Primary Per-Lobe Internal Width (X)" ?type "float" ?defValue 48.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 28.0
    p~>maxValue = 500.0
    p = cdfCreateParam(cdf ?name "PrimaryInnerHeight" ?prompt "Primary Per-Lobe Internal Height (Y)" ?type "float" ?defValue 48.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 28.0
    p~>maxValue = 500.0
    p = cdfCreateParam(cdf ?name "SecondaryWidth" ?prompt "Secondary Horizontal Reference Width" ?type "float" ?defValue 40.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "SecondaryWidthReference" ?prompt "Secondary Width Reference" ?type "cyclic" ?defValue "Inner" ?choices list("Inner" "Outer") ?callback cb)
    p = cdfCreateParam(cdf ?name "SecondaryInnerHeight" ?prompt "Sum of Two Secondary Internal Heights per Lobe" ?type "float" ?defValue 20.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "SecondaryLineW" ?prompt "Secondary Top/Bottom Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "SecondarySideLineW" ?prompt "Secondary Left/Right Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "PrimaryLineW" ?prompt "Outer Primary Line Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "CenterStrapW" ?prompt "Shared Center Strap Width (0 follows Primary)" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=0.0 p~>maxValue=24.0
    p = cdfCreateParam(cdf ?name "SecondaryCenterYOffset" ?prompt "Mirrored Secondary Offset from Each Lobe Center" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "FlipSecondaryTopBottom" ?prompt "Flip Both Secondaries Toward/Away from Center" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "FlipInnerSection" ?prompt "Invert Inner Section2 Opening Relative to Global Flip" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "EnableSecondaryCoils" ?prompt "Enable Both Mirrored Secondary Coils" ?type "boolean" ?defValue t)
    cdfCreateParam(cdf ?name "SecondaryLayer" ?prompt "Secondary Layer" ?type "cyclic" ?defValue "AP" ?choices layerChoices)
    cdfCreateParam(cdf ?name "PrimaryLayer" ?prompt "Primary Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    p = cdfCreateParam(cdf ?name "GroundGap" ?prompt "Ground Ring Gap" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "Ground Ring Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "EnableGroundRing" ?prompt "Enable Ground Ring" ?type "boolean" ?defValue t)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallFigure8Tuned2(libName)
  RfpEight2V1Install(libName "RFP_Figure8Tuned2_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallEight2(libName)
  RfpEight2V1Install(libName "RFP_Eight2_v1")
)

procedure(RfpEight2V1Install(libName cellName)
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
        (PrimaryInnerHeight float 48.0)
        (SecondaryWidth float 40.0)
        (SecondaryWidthReference string "Inner")
        (SecondaryInnerHeight float 20.0)
        (SectionGap float 2.0)
        (TaperRatio float 1.0)
        (SecondaryLineW float 2.0)
        (SecondarySideLineW float 2.0)
        (PrimaryLineW float 12.0)
        (CenterStrapW float 0.0)
        (SecondaryCenterYOffset float 0.0)
        (FlipSecondaryTopBottom "boolean" nil)
        (FlipInnerSection "boolean" nil)
        (EnableSecondaryCoils "boolean" t)
        (SecondaryLayer string "AP")
        (PrimaryLayer string "M9")
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing "boolean" t)
      )
      prog(()
        unless(isCallable('RfpEight2V1Snap)
          procedure(RfpEight2V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )
        unless(isCallable('RfpEight2V1ClampRound)
          procedure(RfpEight2V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpEight2V1Snap(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpEight2V1LayerOrDefault)
          procedure(RfpEight2V1LayerOrDefault(value default)
            if(member(value list("M8" "M9" "AP")) then value else default)
          )
        )
        unless(isCallable('RfpEight2V1CreateRect)
          procedure(RfpEight2V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpEight2V1Snap(min(x0 x1)) RfpEight2V1Snap(min(y0 y1)))
                   list(RfpEight2V1Snap(max(x0 x1)) RfpEight2V1Snap(max(y0 y1)))))
          )
        )
        unless(isCallable('RfpEight2V1CreatePin)
          procedure(RfpEight2V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpEight2V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net errset(fig~>net = net t))
              list(net term fig)
            )
          )
        )
        unless(isCallable('RfpEight2V1DrawOpenLoop)
          procedure(RfpEight2V1DrawOpenLoop(cv layer outerLeft outerBottom outerRight outerTop sideLineW horizontalLineW pinGap openTop termP termN)
            let((center leftGap rightGap pinSize pinY0 pinY1)
              pinSize = 2.0
              center = RfpEight2V1Snap((outerLeft + outerRight) / 2.0)
              leftGap = RfpEight2V1Snap(center - pinGap / 2.0)
              rightGap = RfpEight2V1Snap(center + pinGap / 2.0)
              RfpEight2V1CreateRect(cv list(layer "drawing") outerLeft outerBottom (outerLeft + sideLineW) outerTop)
              RfpEight2V1CreateRect(cv list(layer "drawing") (outerRight - sideLineW) outerBottom outerRight outerTop)
              if(openTop then
                RfpEight2V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight (outerBottom + horizontalLineW))
                RfpEight2V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - horizontalLineW) leftGap outerTop)
                RfpEight2V1CreateRect(cv list(layer "drawing") rightGap (outerTop - horizontalLineW) outerRight outerTop)
                pinY0 = RfpEight2V1Snap(outerTop - horizontalLineW + max(0.0 (horizontalLineW - pinSize) / 2.0))
              else
                RfpEight2V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - horizontalLineW) outerRight outerTop)
                RfpEight2V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap (outerBottom + horizontalLineW))
                RfpEight2V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight (outerBottom + horizontalLineW))
                pinY0 = RfpEight2V1Snap(outerBottom + max(0.0 (horizontalLineW - pinSize) / 2.0))
              )
              pinY1 = RfpEight2V1Snap(pinY0 + pinSize)
              RfpEight2V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
              RfpEight2V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
            )
          )
        )
        unless(isCallable('RfpEight2V1CreateCtPin)
          procedure(RfpEight2V1CreateCtPin(cv termName layer outerLeft outerBottom outerRight outerTop lineW openTop)
            let((centerX y0)
              centerX = RfpEight2V1Snap((outerLeft + outerRight) / 2.0)
              if(openTop then
                y0 = RfpEight2V1Snap(outerBottom + max(0.0 (lineW - 2.0) / 2.0))
              else
                y0 = RfpEight2V1Snap(outerTop - lineW + max(0.0 (lineW - 2.0) / 2.0))
              )
              RfpEight2V1CreatePin(cv termName layer (centerX - 1.0) y0 (centerX + 1.0) (y0 + 2.0))
            )
          )
        )

        let((primaryInnerWidth primaryInnerHeight secondaryWidth secondaryWidthReference
              sectionGap taperRatio ih1 ih2 secHeights cursor y0 y1 j suffix sectionFlip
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
          primaryInnerWidth = RfpEight2V1ClampRound(PrimaryInnerWidth 48.0 28.0 500.0)
          primaryInnerHeight = RfpEight2V1ClampRound(PrimaryInnerHeight 48.0 28.0 500.0)
          secondaryWidth = RfpEight2V1ClampRound(SecondaryWidth 40.0 10.0 400.0)
          secondaryWidthReference = if(member(SecondaryWidthReference list("Inner" "Outer")) then SecondaryWidthReference else "Inner")
          secondaryInnerHeight = RfpEight2V1ClampRound(SecondaryInnerHeight 20.0 2.0 400.0)
          sectionGap=RfpEight2V1ClampRound(SectionGap 2.0 1.0 20.0)
          taperRatio=RfpEight2V1ClampRound(TaperRatio 1.0 0.2 5.0)
          secondaryLineW = RfpEight2V1ClampRound(SecondaryLineW 2.0 2.0 10.0)
          secondarySideLineW = RfpEight2V1ClampRound(SecondarySideLineW 2.0 2.0 10.0)
          if(equal(secondaryWidthReference "Outer") then
            minOuterWidth = RfpEight2V1Snap(10.0 + 2.0 * secondarySideLineW)
            secondaryOuterWidth = max(secondaryWidth minOuterWidth)
            secondaryInnerWidth = RfpEight2V1Snap(secondaryOuterWidth - 2.0 * secondarySideLineW)
          else
            secondaryInnerWidth = secondaryWidth
            secondaryOuterWidth = RfpEight2V1Snap(secondaryInnerWidth + 2.0 * secondarySideLineW)
          )
          primaryLineW = RfpEight2V1ClampRound(PrimaryLineW 12.0 2.0 24.0)
          centerStrapW = if(CenterStrapW<=0.0 then primaryLineW else RfpEight2V1ClampRound(CenterStrapW 0.0 2.0 24.0))
          secondaryCenterYOffset = RfpEight2V1ClampRound(SecondaryCenterYOffset 0.0 -400.0 400.0)
          flipSecondary = if(FlipSecondaryTopBottom == t then t else nil)
          enableSecondary = if(EnableSecondaryCoils == nil then nil else t)
          secLayer = RfpEight2V1LayerOrDefault(SecondaryLayer "AP")
          primaryLayer = RfpEight2V1LayerOrDefault(PrimaryLayer "M9")
          groundGap = RfpEight2V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpEight2V1ClampRound(GroundWidth 12.0 12.0 24.0)
          groundLayer = RfpEight2V1LayerOrDefault(GroundLayer "M9")
          enableGround = if(EnableGroundRing == nil then nil else t)
          pinGap = 2.0
          pinSize = 2.0

          innerLeft = RfpEight2V1Snap(0.0 - primaryInnerWidth / 2.0)
          innerRight = RfpEight2V1Snap(primaryInnerWidth / 2.0)
          outerLeft = RfpEight2V1Snap(innerLeft - primaryLineW)
          outerRight = RfpEight2V1Snap(innerRight + primaryLineW)
          centerHalf = RfpEight2V1Snap(centerStrapW / 2.0)
          topInnerBottom = centerHalf
          topInnerTop = RfpEight2V1Snap(centerHalf + primaryInnerHeight)
          bottomInnerTop = 0.0 - centerHalf
          bottomInnerBottom = RfpEight2V1Snap(bottomInnerTop - primaryInnerHeight)
          outerTop = RfpEight2V1Snap(topInnerTop + primaryLineW)
          outerBottom = 0.0 - outerTop
          leftGap = 0.0 - pinGap / 2.0
          rightGap = pinGap / 2.0

          ; Primary figure-eight: two side rails, one shared center strap, and
          ; mirrored split outer rails. The center strap is intentionally one
          ; rectangle of thickness centerStrapW, never two overlapping rails.
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft outerBottom innerLeft outerTop)
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") innerRight outerBottom outerRight outerTop)
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft (0.0-centerHalf) outerRight centerHalf)
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft topInnerTop leftGap outerTop)
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") rightGap topInnerTop outerRight outerTop)
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft outerBottom leftGap bottomInnerBottom)
          RfpEight2V1CreateRect(pcCellView list(primaryLayer "drawing") rightGap outerBottom outerRight bottomInnerBottom)

          topPinY0 = RfpEight2V1Snap(topInnerTop + max(0.0 (primaryLineW-pinSize)/2.0))
          topPinY1 = RfpEight2V1Snap(topPinY0 + pinSize)
          bottomPinY0 = RfpEight2V1Snap(outerBottom + max(0.0 (primaryLineW-pinSize)/2.0))
          bottomPinY1 = RfpEight2V1Snap(bottomPinY0 + pinSize)
          RfpEight2V1CreatePin(pcCellView "PRI_TOP_P" primaryLayer (leftGap-pinSize) topPinY0 leftGap topPinY1)
          RfpEight2V1CreatePin(pcCellView "PRI_TOP_N" primaryLayer rightGap topPinY0 (rightGap+pinSize) topPinY1)
          RfpEight2V1CreatePin(pcCellView "PRI_BOT_P" primaryLayer (leftGap-pinSize) bottomPinY0 leftGap bottomPinY1)
          RfpEight2V1CreatePin(pcCellView "PRI_BOT_N" primaryLayer rightGap bottomPinY0 (rightGap+pinSize) bottomPinY1)
          ctY0 = 0.0 - 1.0
          RfpEight2V1CreatePin(pcCellView "CTP" primaryLayer -1.0 ctY0 1.0 (ctY0+2.0))

          ; Two sections per lobe, counted physically as FOUR coils in total.
          ih1=RfpEight2V1Snap(secondaryInnerHeight/(1.0+taperRatio))
          ih2=RfpEight2V1Snap(secondaryInnerHeight-ih1)
          unless(ih1>=0.3 && ih2>=0.3 error("Two-section internal height too small\n"))
          secHeights=list(ih1+2.0*secondaryLineW ih2+2.0*secondaryLineW)
          topLobeCenter=RfpEight2V1Snap((topInnerBottom+topInnerTop)/2.0)
          topSecCenter=RfpEight2V1Snap(topLobeCenter+secondaryCenterYOffset)
          ; Start at the OUTSIDE of the upper lobe, then walk toward the shared strap.
          cursor=topSecCenter+(secondaryInnerHeight+4.0*secondaryLineW+sectionGap)/2.0
          j=0
          when(enableSecondary
            foreach(height secHeights
              j=j+1 suffix=sprintf(nil "%d" j)
              sectionFlip=if(j==2 && FlipInnerSection==t then !flipSecondary else flipSecondary)
              y1=RfpEight2V1Snap(cursor) y0=RfpEight2V1Snap(cursor-height)
              RfpEight2V1DrawOpenLoop(pcCellView secLayer (-secondaryOuterWidth/2.0) y0 (secondaryOuterWidth/2.0) y1
                secondarySideLineW secondaryLineW pinGap if(sectionFlip then nil else t) strcat("SEC_TOP" suffix "_P") strcat("SEC_TOP" suffix "_N"))
              RfpEight2V1CreateCtPin(pcCellView strcat("CTN_TOP" suffix) secLayer (-secondaryOuterWidth/2.0) y0 (secondaryOuterWidth/2.0) y1 secondaryLineW if(sectionFlip then nil else t))
              RfpEight2V1DrawOpenLoop(pcCellView secLayer (-secondaryOuterWidth/2.0) (-y1) (secondaryOuterWidth/2.0) (-y0)
                secondarySideLineW secondaryLineW pinGap if(sectionFlip then t else nil) strcat("SEC_BOT" suffix "_P") strcat("SEC_BOT" suffix "_N"))
              RfpEight2V1CreateCtPin(pcCellView strcat("CTN_BOT" suffix) secLayer (-secondaryOuterWidth/2.0) (-y1) (secondaryOuterWidth/2.0) (-y0) secondaryLineW if(sectionFlip then t else nil))
              cursor=y0-sectionGap
            )
          )

          when(enableGround
            groundInnerLeft = RfpEight2V1Snap(outerLeft - groundGap)
            groundInnerRight = RfpEight2V1Snap(outerRight + groundGap)
            groundInnerBottom = RfpEight2V1Snap(outerBottom - groundGap)
            groundInnerTop = RfpEight2V1Snap(outerTop + groundGap)
            groundOuterLeft = RfpEight2V1Snap(groundInnerLeft - groundWidth)
            groundOuterRight = RfpEight2V1Snap(groundInnerRight + groundWidth)
            groundOuterBottom = RfpEight2V1Snap(groundInnerBottom - groundWidth)
            groundOuterTop = RfpEight2V1Snap(groundInnerTop + groundWidth)
            RfpEight2V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
            RfpEight2V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
            RfpEight2V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
            RfpEight2V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
            avssCx = 0.0
            avssBottomCy = RfpEight2V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
            avssTopCy = 0.0 - avssBottomCy
            avssNet = dbCreateNet(pcCellView "AVSS")
            avssTerm = dbCreateTerm(avssNet "AVSS" "inputOutput")
            avssBottomFig = RfpEight2V1CreateRect(pcCellView list(groundLayer "pin")
              (avssCx-1.0) (avssBottomCy-1.0) (avssCx+1.0) (avssBottomCy+1.0))
            avssTopFig = RfpEight2V1CreateRect(pcCellView list(groundLayer "pin")
              (avssCx-1.0) (avssTopCy-1.0) (avssCx+1.0) (avssTopCy+1.0))
            dbCreatePin(avssNet avssBottomFig)
            dbCreatePin(avssNet avssTopFig)
            when(avssBottomFig && avssNet errset(avssBottomFig~>net = avssNet t))
            when(avssTopFig && avssNet errset(avssTopFig~>net = avssNet t))
          )
        )
      )
    )
    RfpEight2V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
