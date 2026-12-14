; SPDX-License-Identifier: MIT
; Figure-eight primary with one mirrored secondary per lobe.
; Call rfpInstallFigure8Tuned1("YourScratchLib") to create RFP_Figure8Tuned1_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpEight1V1Callback()
  "{let((grid minOuterWidth)
      grid = 200.0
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
      cdfgData->PrimaryLineW->value = max(4.0 min(24.0 cdfgData->PrimaryLineW->value))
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
      cdfgData->SecondaryCenterYOffset->value = pcRound(cdfgData->SecondaryCenterYOffset->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpEight1V1CreateCdf(libName cellName)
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
        "PrimaryInnerWidth" "PrimaryInnerHeight"
        "SecondaryWidth" "SecondaryWidthReference"
        "SecondaryInnerHeight" "SecondaryLineW" "SecondarySideLineW"
        "PrimaryLineW" "SecondaryCenterYOffset" "FlipSecondaryTopBottom"
        "EnableSecondaryCoils" "SecondaryLayer" "PrimaryLayer"
        "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
      old = cdfFindParamByName(cdf paramName)
      when(old cdfDeleteParam(old))
    )
    cb = RfpEight1V1Callback()
    layerChoices = list("M8" "M9" "AP")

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
    p = cdfCreateParam(cdf ?name "SecondaryInnerHeight" ?prompt "Secondary Internal Height per Lobe" ?type "float" ?defValue 40.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "SecondaryLineW" ?prompt "Secondary Top/Bottom Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "SecondarySideLineW" ?prompt "Secondary Left/Right Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "PrimaryLineW" ?prompt "Primary Line Width including Shared Center Strap" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 4.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "SecondaryCenterYOffset" ?prompt "Mirrored Secondary Offset from Each Lobe Center" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "FlipSecondaryTopBottom" ?prompt "Flip Both Secondaries Toward/Away from Center" ?type "boolean" ?defValue nil)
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

procedure(rfpInstallFigure8Tuned1(libName)
  RfpEight1V1Install(libName "RFP_Figure8Tuned1_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallEight1(libName)
  RfpEight1V1Install(libName "RFP_Eight1_v1")
)

procedure(RfpEight1V1Install(libName cellName)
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
        (SecondaryInnerHeight float 40.0)
        (SecondaryLineW float 2.0)
        (SecondarySideLineW float 2.0)
        (PrimaryLineW float 12.0)
        (SecondaryCenterYOffset float 0.0)
        (FlipSecondaryTopBottom "boolean" nil)
        (EnableSecondaryCoils "boolean" t)
        (SecondaryLayer string "AP")
        (PrimaryLayer string "M9")
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing "boolean" t)
      )
      prog(()
        unless(isCallable('RfpEight1V1Snap)
          procedure(RfpEight1V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )
        unless(isCallable('RfpEight1V1ClampRound)
          procedure(RfpEight1V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpEight1V1Snap(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpEight1V1LayerOrDefault)
          procedure(RfpEight1V1LayerOrDefault(value default)
            if(member(value list("M8" "M9" "AP")) then value else default)
          )
        )
        unless(isCallable('RfpEight1V1CreateRect)
          procedure(RfpEight1V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpEight1V1Snap(min(x0 x1)) RfpEight1V1Snap(min(y0 y1)))
                   list(RfpEight1V1Snap(max(x0 x1)) RfpEight1V1Snap(max(y0 y1)))))
          )
        )
        unless(isCallable('RfpEight1V1CreatePin)
          procedure(RfpEight1V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpEight1V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net errset(fig~>net = net t))
              list(net term fig)
            )
          )
        )
        unless(isCallable('RfpEight1V1DrawOpenLoop)
          procedure(RfpEight1V1DrawOpenLoop(cv layer outerLeft outerBottom outerRight outerTop sideLineW horizontalLineW pinGap openTop termP termN)
            let((center leftGap rightGap pinSize pinY0 pinY1)
              pinSize = 2.0
              center = RfpEight1V1Snap((outerLeft + outerRight) / 2.0)
              leftGap = RfpEight1V1Snap(center - pinGap / 2.0)
              rightGap = RfpEight1V1Snap(center + pinGap / 2.0)
              RfpEight1V1CreateRect(cv list(layer "drawing") outerLeft outerBottom (outerLeft + sideLineW) outerTop)
              RfpEight1V1CreateRect(cv list(layer "drawing") (outerRight - sideLineW) outerBottom outerRight outerTop)
              if(openTop then
                RfpEight1V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight (outerBottom + horizontalLineW))
                RfpEight1V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - horizontalLineW) leftGap outerTop)
                RfpEight1V1CreateRect(cv list(layer "drawing") rightGap (outerTop - horizontalLineW) outerRight outerTop)
                pinY0 = RfpEight1V1Snap(outerTop - horizontalLineW + max(0.0 (horizontalLineW - pinSize) / 2.0))
              else
                RfpEight1V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - horizontalLineW) outerRight outerTop)
                RfpEight1V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap (outerBottom + horizontalLineW))
                RfpEight1V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight (outerBottom + horizontalLineW))
                pinY0 = RfpEight1V1Snap(outerBottom + max(0.0 (horizontalLineW - pinSize) / 2.0))
              )
              pinY1 = RfpEight1V1Snap(pinY0 + pinSize)
              RfpEight1V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
              RfpEight1V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
            )
          )
        )
        unless(isCallable('RfpEight1V1CreateCtPin)
          procedure(RfpEight1V1CreateCtPin(cv termName layer outerLeft outerBottom outerRight outerTop lineW openTop)
            let((centerX y0)
              centerX = RfpEight1V1Snap((outerLeft + outerRight) / 2.0)
              if(openTop then
                y0 = RfpEight1V1Snap(outerBottom + max(0.0 (lineW - 2.0) / 2.0))
              else
                y0 = RfpEight1V1Snap(outerTop - lineW + max(0.0 (lineW - 2.0) / 2.0))
              )
              RfpEight1V1CreatePin(cv termName layer (centerX - 1.0) y0 (centerX + 1.0) (y0 + 2.0))
            )
          )
        )

        let((primaryInnerWidth primaryInnerHeight secondaryWidth secondaryWidthReference
              secondaryInnerWidth secondaryOuterWidth secondaryInnerHeight
              secondaryLineW secondarySideLineW primaryLineW secondaryCenterYOffset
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
          primaryInnerWidth = RfpEight1V1ClampRound(PrimaryInnerWidth 48.0 28.0 500.0)
          primaryInnerHeight = RfpEight1V1ClampRound(PrimaryInnerHeight 48.0 28.0 500.0)
          secondaryWidth = RfpEight1V1ClampRound(SecondaryWidth 40.0 10.0 400.0)
          secondaryWidthReference = if(member(SecondaryWidthReference list("Inner" "Outer")) then SecondaryWidthReference else "Inner")
          secondaryInnerHeight = RfpEight1V1ClampRound(SecondaryInnerHeight 40.0 2.0 400.0)
          secondaryLineW = RfpEight1V1ClampRound(SecondaryLineW 2.0 2.0 10.0)
          secondarySideLineW = RfpEight1V1ClampRound(SecondarySideLineW 2.0 2.0 10.0)
          if(equal(secondaryWidthReference "Outer") then
            minOuterWidth = RfpEight1V1Snap(10.0 + 2.0 * secondarySideLineW)
            secondaryOuterWidth = max(secondaryWidth minOuterWidth)
            secondaryInnerWidth = RfpEight1V1Snap(secondaryOuterWidth - 2.0 * secondarySideLineW)
          else
            secondaryInnerWidth = secondaryWidth
            secondaryOuterWidth = RfpEight1V1Snap(secondaryInnerWidth + 2.0 * secondarySideLineW)
          )
          primaryLineW = RfpEight1V1ClampRound(PrimaryLineW 12.0 4.0 24.0)
          secondaryCenterYOffset = RfpEight1V1ClampRound(SecondaryCenterYOffset 0.0 -400.0 400.0)
          flipSecondary = if(FlipSecondaryTopBottom == t then t else nil)
          enableSecondary = if(EnableSecondaryCoils == nil then nil else t)
          secLayer = RfpEight1V1LayerOrDefault(SecondaryLayer "AP")
          primaryLayer = RfpEight1V1LayerOrDefault(PrimaryLayer "M9")
          groundGap = RfpEight1V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpEight1V1ClampRound(GroundWidth 12.0 12.0 24.0)
          groundLayer = RfpEight1V1LayerOrDefault(GroundLayer "M9")
          enableGround = if(EnableGroundRing == nil then nil else t)
          pinGap = 2.0
          pinSize = 2.0

          innerLeft = RfpEight1V1Snap(0.0 - primaryInnerWidth / 2.0)
          innerRight = RfpEight1V1Snap(primaryInnerWidth / 2.0)
          outerLeft = RfpEight1V1Snap(innerLeft - primaryLineW)
          outerRight = RfpEight1V1Snap(innerRight + primaryLineW)
          centerHalf = RfpEight1V1Snap(primaryLineW / 2.0)
          topInnerBottom = centerHalf
          topInnerTop = RfpEight1V1Snap(centerHalf + primaryInnerHeight)
          bottomInnerTop = 0.0 - centerHalf
          bottomInnerBottom = RfpEight1V1Snap(bottomInnerTop - primaryInnerHeight)
          outerTop = RfpEight1V1Snap(topInnerTop + primaryLineW)
          outerBottom = 0.0 - outerTop
          leftGap = 0.0 - pinGap / 2.0
          rightGap = pinGap / 2.0

          ; Primary figure-eight: two side rails, one shared center strap, and
          ; mirrored split outer rails. The center strap is intentionally one
          ; rectangle of thickness PrimaryLineW, never two overlapping rails.
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft outerBottom innerLeft outerTop)
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") innerRight outerBottom outerRight outerTop)
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft (0.0-centerHalf) outerRight centerHalf)
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft topInnerTop leftGap outerTop)
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") rightGap topInnerTop outerRight outerTop)
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") outerLeft outerBottom leftGap bottomInnerBottom)
          RfpEight1V1CreateRect(pcCellView list(primaryLayer "drawing") rightGap outerBottom outerRight bottomInnerBottom)

          topPinY0 = RfpEight1V1Snap(topInnerTop + max(0.0 (primaryLineW-pinSize)/2.0))
          topPinY1 = RfpEight1V1Snap(topPinY0 + pinSize)
          bottomPinY0 = RfpEight1V1Snap(outerBottom + max(0.0 (primaryLineW-pinSize)/2.0))
          bottomPinY1 = RfpEight1V1Snap(bottomPinY0 + pinSize)
          RfpEight1V1CreatePin(pcCellView "PRI_TOP_P" primaryLayer (leftGap-pinSize) topPinY0 leftGap topPinY1)
          RfpEight1V1CreatePin(pcCellView "PRI_TOP_N" primaryLayer rightGap topPinY0 (rightGap+pinSize) topPinY1)
          RfpEight1V1CreatePin(pcCellView "PRI_BOT_P" primaryLayer (leftGap-pinSize) bottomPinY0 leftGap bottomPinY1)
          RfpEight1V1CreatePin(pcCellView "PRI_BOT_N" primaryLayer rightGap bottomPinY0 (rightGap+pinSize) bottomPinY1)
          ctY0 = 0.0 - 1.0
          RfpEight1V1CreatePin(pcCellView "CTP" primaryLayer -1.0 ctY0 1.0 (ctY0+2.0))

          ; One secondary per lobe. The bottom coil is the exact X-axis mirror
          ; of the top coil, including its opening and opposite-side CT pin.
          secInnerHalfW = RfpEight1V1Snap(secondaryInnerWidth / 2.0)
          secOuterHalfW = RfpEight1V1Snap(secondaryOuterWidth / 2.0)
          secInnerHalfH = RfpEight1V1Snap(secondaryInnerHeight / 2.0)
          secOuterHalfH = RfpEight1V1Snap(secInnerHalfH + secondaryLineW)
          topLobeCenter = RfpEight1V1Snap((topInnerBottom + topInnerTop) / 2.0)
          topSecCenter = RfpEight1V1Snap(topLobeCenter + secondaryCenterYOffset)
          bottomSecCenter = 0.0 - topSecCenter
          topSecLeft = 0.0 - secOuterHalfW
          topSecRight = secOuterHalfW
          topSecBottom = RfpEight1V1Snap(topSecCenter - secOuterHalfH)
          topSecTop = RfpEight1V1Snap(topSecCenter + secOuterHalfH)
          bottomSecLeft = topSecLeft
          bottomSecRight = topSecRight
          bottomSecBottom = 0.0 - topSecTop
          bottomSecTop = 0.0 - topSecBottom
          topOpenTop = if(flipSecondary then nil else t)
          bottomOpenTop = if(flipSecondary then t else nil)
          when(enableSecondary
            RfpEight1V1DrawOpenLoop(pcCellView secLayer topSecLeft topSecBottom topSecRight topSecTop
              secondarySideLineW secondaryLineW pinGap topOpenTop "SEC_TOP_P" "SEC_TOP_N")
            RfpEight1V1CreateCtPin(pcCellView "CTN_TOP" secLayer topSecLeft topSecBottom topSecRight topSecTop secondaryLineW topOpenTop)
            RfpEight1V1DrawOpenLoop(pcCellView secLayer bottomSecLeft bottomSecBottom bottomSecRight bottomSecTop
              secondarySideLineW secondaryLineW pinGap bottomOpenTop "SEC_BOT_P" "SEC_BOT_N")
            RfpEight1V1CreateCtPin(pcCellView "CTN_BOT" secLayer bottomSecLeft bottomSecBottom bottomSecRight bottomSecTop secondaryLineW bottomOpenTop)
          )

          when(enableGround
            groundInnerLeft = RfpEight1V1Snap(outerLeft - groundGap)
            groundInnerRight = RfpEight1V1Snap(outerRight + groundGap)
            groundInnerBottom = RfpEight1V1Snap(outerBottom - groundGap)
            groundInnerTop = RfpEight1V1Snap(outerTop + groundGap)
            groundOuterLeft = RfpEight1V1Snap(groundInnerLeft - groundWidth)
            groundOuterRight = RfpEight1V1Snap(groundInnerRight + groundWidth)
            groundOuterBottom = RfpEight1V1Snap(groundInnerBottom - groundWidth)
            groundOuterTop = RfpEight1V1Snap(groundInnerTop + groundWidth)
            RfpEight1V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
            RfpEight1V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
            RfpEight1V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
            RfpEight1V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
            avssCx = 0.0
            avssBottomCy = RfpEight1V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
            avssTopCy = 0.0 - avssBottomCy
            avssNet = dbCreateNet(pcCellView "AVSS")
            avssTerm = dbCreateTerm(avssNet "AVSS" "inputOutput")
            avssBottomFig = RfpEight1V1CreateRect(pcCellView list(groundLayer "pin")
              (avssCx-1.0) (avssBottomCy-1.0) (avssCx+1.0) (avssBottomCy+1.0))
            avssTopFig = RfpEight1V1CreateRect(pcCellView list(groundLayer "pin")
              (avssCx-1.0) (avssTopCy-1.0) (avssCx+1.0) (avssTopCy+1.0))
            dbCreatePin(avssNet avssBottomFig)
            dbCreatePin(avssNet avssTopFig)
            when(avssBottomFig && avssNet errset(avssBottomFig~>net = avssNet t))
            when(avssTopFig && avssNet errset(avssTopFig~>net = avssNet t))
          )
        )
      )
    )
    RfpEight1V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
