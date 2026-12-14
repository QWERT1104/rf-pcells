; SPDX-License-Identifier: MIT
; Two-secondary transformer with a fixed primary window and an optional ground ring.
; Call rfpInstallSplitXfmr2("YourScratchLib") to create RFP_SplitXfmr2_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpSplit2V1Callback()
  "{let((grid ratioGrid maxPinGapBySecondary allowPrimarySecondaryOverlap allowSecondaryOverlap primaryGapMin verticalGapMin)
      grid = 200.0
      ratioGrid = 100.0
      allowPrimarySecondaryOverlap = !equal(cdfgData->LowerLayer->value cdfgData->OuterLayer->value) && !equal(cdfgData->UpperLayer->value cdfgData->OuterLayer->value)
      allowSecondaryOverlap = allowPrimarySecondaryOverlap && !equal(cdfgData->LowerLayer->value cdfgData->UpperLayer->value)
      primaryGapMin = if(allowPrimarySecondaryOverlap then -20.0 else 2.0)
      verticalGapMin = if(allowSecondaryOverlap then -20.0 else 2.0)

      cdfgData->OuterW->value = max(20.0 min(400.0 cdfgData->OuterW->value))
      cdfgData->OuterH->value = max(20.0 min(400.0 cdfgData->OuterH->value))
      cdfgData->TaperRatio->value = max(0.1 min(5.0 cdfgData->TaperRatio->value))
      cdfgData->InnerLineW->value = max(2.0 min(12.0 cdfgData->InnerLineW->value))
      cdfgData->SecondarySideGap->value = max(primaryGapMin min(20.0 cdfgData->SecondarySideGap->value))
      cdfgData->SecondaryTopGap->value = max(primaryGapMin min(20.0 cdfgData->SecondaryTopGap->value))
      cdfgData->SecondaryBottomGap->value = max(primaryGapMin min(20.0 cdfgData->SecondaryBottomGap->value))
      cdfgData->SecondaryVerticalGap->value = max(verticalGapMin min(20.0 cdfgData->SecondaryVerticalGap->value))
      cdfgData->OuterLineW->value = max(2.0 min(20.0 cdfgData->OuterLineW->value))
      cdfgData->PinGap->value = max(2.0 min(20.0 cdfgData->PinGap->value))
      maxPinGapBySecondary = max(2.0 min(20.0 cdfgData->OuterW->value - 2.0*cdfgData->SecondarySideGap->value - 4.0))
      cdfgData->PinGap->value = min(cdfgData->PinGap->value maxPinGapBySecondary)
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))

      cdfgData->OuterW->value = pcRound(cdfgData->OuterW->value * grid) / grid
      cdfgData->OuterH->value = pcRound(cdfgData->OuterH->value * grid) / grid
      cdfgData->TaperRatio->value = pcRound(cdfgData->TaperRatio->value * ratioGrid) / ratioGrid
      cdfgData->InnerLineW->value = pcRound(cdfgData->InnerLineW->value * grid) / grid
      cdfgData->SecondarySideGap->value = pcRound(cdfgData->SecondarySideGap->value * grid) / grid
      cdfgData->SecondaryTopGap->value = pcRound(cdfgData->SecondaryTopGap->value * grid) / grid
      cdfgData->SecondaryBottomGap->value = pcRound(cdfgData->SecondaryBottomGap->value * grid) / grid
      cdfgData->SecondaryVerticalGap->value = pcRound(cdfgData->SecondaryVerticalGap->value * grid) / grid
      cdfgData->OuterLineW->value = pcRound(cdfgData->OuterLineW->value * grid) / grid
      cdfgData->PinGap->value = pcRound(cdfgData->PinGap->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpSplit2V1CreateCdf(libName cellName)
  let((cell cdf cb old p layerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("OuterW" "OuterH" "InnerW" "InnerH"
                           "TaperRatio" "InnerLineW" "InnerPinGap" "OuterPinGap"
                           "PinGap" "InnerCoilGap" "OuterInnerGap"
                           "SecondarySideGap" "SecondaryTopGap" "SecondaryBottomGap"
                           "SecondaryVerticalGap" "OuterLineW"
                           "OuterLineGap" "OuterLayer" "LowerLayer" "UpperLayer"
                           "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpSplit2V1Callback()
    layerChoices = list("M8" "M9" "AP")

    p = cdfCreateParam(cdf ?name "OuterW" ?prompt "Primary Inner Window Width" ?type "float" ?defValue 70.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "OuterH" ?prompt "Primary Inner Window Height" ?type "float" ?defValue 50.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "TaperRatio" ?prompt "Upper/Lower Secondary Inner Height Ratio" ?type "float" ?defValue 1.4 ?callback cb)
    p~>minValue = 0.1
    p~>maxValue = 5.0
    p = cdfCreateParam(cdf ?name "InnerLineW" ?prompt "Secondary Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "SecondarySideGap" ?prompt "Primary-To-Secondary Left/Right Gap (Conditional Negative)" ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -20.0
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "SecondaryTopGap" ?prompt "Primary-To-Secondary Top Gap (Conditional Negative)" ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -20.0
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "SecondaryBottomGap" ?prompt "Primary-To-Secondary Bottom Gap (Conditional Negative)" ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -20.0
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "SecondaryVerticalGap" ?prompt "Vertical Gap Between Secondaries (Conditional Negative)" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -20.0
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "OuterLineW" ?prompt "Primary Line Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "PinGap" ?prompt "Signal Pin Opening Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 20.0
    cdfCreateParam(cdf ?name "OuterLayer" ?prompt "Primary Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices ?callback cb)
    cdfCreateParam(cdf ?name "UpperLayer" ?prompt "Upper Secondary Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices ?callback cb)
    cdfCreateParam(cdf ?name "LowerLayer" ?prompt "Lower Secondary Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices ?callback cb)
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

procedure(rfpInstallSplitXfmr2(libName)
  RfpSplit2V1Install(libName "RFP_SplitXfmr2_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallSplit2(libName)
  RfpSplit2V1Install(libName "RFP_Split2_v1")
)

procedure(RfpSplit2V1Install(libName cellName)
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
        (OuterW float 70.0)
        (OuterH float 50.0)
        (TaperRatio float 1.4)
        (InnerLineW float 2.0)
        (SecondarySideGap float 4.0)
        (SecondaryTopGap float 4.0)
        (SecondaryBottomGap float 4.0)
        (SecondaryVerticalGap float 2.0)
        (OuterLineW float 12.0)
        (PinGap float 2.0)
        (OuterLayer string "M9")
        (UpperLayer string "M9")
        (LowerLayer string "M9")
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing boolean nil)
      )
      prog(()
        unless(isCallable('RfpSplit2V1Snap)
          procedure(RfpSplit2V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )

        unless(isCallable('RfpSplit2V1ClampRound)
          procedure(RfpSplit2V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpSplit2V1Snap(max(minVal min(maxVal v)))
            )
          )
        )

        unless(isCallable('RfpSplit2V1ClampRatio)
          procedure(RfpSplit2V1ClampRatio(value)
            let((v)
              v = value
              unless(numberp(v) v = 1.4)
              pcRound(max(0.1 min(5.0 v)) * 100.0) / 100.0
            )
          )
        )

        unless(isCallable('RfpSplit2V1LayerOrDefault)
          procedure(RfpSplit2V1LayerOrDefault(value default)
            let((legal)
              legal = list("M8" "M9" "AP")
              if(member(value legal) then value else default)
            )
          )
        )

        unless(isCallable('RfpSplit2V1Require)
          procedure(RfpSplit2V1Require(ok message)
            unless(ok
              error("RFP_SPLIT2_ILLEGAL_PARAM %s\n" message)
            )
          )
        )

        unless(isCallable('RfpSplit2V1CreateRect)
          procedure(RfpSplit2V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpSplit2V1Snap(min(x0 x1)) RfpSplit2V1Snap(min(y0 y1)))
                   list(RfpSplit2V1Snap(max(x0 x1)) RfpSplit2V1Snap(max(y0 y1)))))
          )
        )

        unless(isCallable('RfpSplit2V1CreatePin)
          procedure(RfpSplit2V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpSplit2V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              list(net term fig)
            )
          )
        )

        unless(isCallable('RfpSplit2V1DrawBottomOpenLoop)
          procedure(RfpSplit2V1DrawBottomOpenLoop(cv layer outerLeft outerBottom outerRight outerTop lineW pinGap termP termN)
            let((center leftGap rightGap pinSize pinY0 pinY1)
              pinSize = 2.0
              center = (outerLeft + outerRight) / 2.0
              leftGap = center - pinGap / 2.0
              rightGap = center + pinGap / 2.0
              RfpSplit2V1CreateRect(cv list(layer "drawing") outerLeft outerBottom (outerLeft + lineW) outerTop)
              RfpSplit2V1CreateRect(cv list(layer "drawing") (outerRight - lineW) outerBottom outerRight outerTop)
              RfpSplit2V1CreateRect(cv list(layer "drawing") outerLeft (outerTop - lineW) outerRight outerTop)
              RfpSplit2V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap (outerBottom + lineW))
              RfpSplit2V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight (outerBottom + lineW))
              pinY0 = RfpSplit2V1Snap(outerBottom + max(0.0 (lineW - pinSize) / 2.0))
              pinY1 = RfpSplit2V1Snap(pinY0 + pinSize)
              RfpSplit2V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
              RfpSplit2V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
            )
          )
        )

        let((pinSize ctPinSize outerW outerH taperRatio innerLineW
              secondarySideGap secondaryTopGap secondaryBottomGap secondaryVerticalGap
              outerLineW pinGap outerLayer upperLayer lowerLayer allowPrimarySecondaryOverlap
              allowSecondaryOverlap primaryGapMin verticalGapMin groundGap groundWidth groundLayer
              primaryOuterLeft primaryOuterBottom primaryOuterRight primaryOuterTop
              primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop
              secOuterW secInnerW secTotalOuterH lowerInnerHRaw upperInnerHRaw
              lowerInnerH lowerOuterH upperOuterH upperInnerH
              secOuterLeft secOuterRight lowerOuterBottom lowerOuterTop upperOuterBottom upperOuterTop
              xCenter lowerCtY0 lowerCtY1 upperCtY0 upperCtY1 primaryCtY0 primaryCtY1
              groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop
              groundOuterLeft groundOuterRight groundOuterBottom groundOuterTop avssCx avssCy avssNet avssFig)
          pinSize = 2.0
          ctPinSize = 2.0
          outerW = RfpSplit2V1ClampRound(OuterW 70.0 20.0 400.0)
          outerH = RfpSplit2V1ClampRound(OuterH 50.0 20.0 400.0)
          taperRatio = RfpSplit2V1ClampRatio(TaperRatio)
          innerLineW = RfpSplit2V1ClampRound(InnerLineW 2.0 2.0 12.0)
          outerLineW = RfpSplit2V1ClampRound(OuterLineW 12.0 2.0 20.0)
          pinGap = RfpSplit2V1ClampRound(PinGap 2.0 2.0 20.0)
          outerLayer = RfpSplit2V1LayerOrDefault(OuterLayer "M9")
          upperLayer = RfpSplit2V1LayerOrDefault(UpperLayer "M9")
          lowerLayer = RfpSplit2V1LayerOrDefault(LowerLayer "M9")
          allowPrimarySecondaryOverlap = !equal(lowerLayer outerLayer) && !equal(upperLayer outerLayer)
          allowSecondaryOverlap = allowPrimarySecondaryOverlap && !equal(lowerLayer upperLayer)
          primaryGapMin = if(allowPrimarySecondaryOverlap then -20.0 else 2.0)
          verticalGapMin = if(allowSecondaryOverlap then -20.0 else 2.0)
          secondarySideGap = RfpSplit2V1ClampRound(SecondarySideGap 4.0 primaryGapMin 20.0)
          secondaryTopGap = RfpSplit2V1ClampRound(SecondaryTopGap 4.0 primaryGapMin 20.0)
          secondaryBottomGap = RfpSplit2V1ClampRound(SecondaryBottomGap 4.0 primaryGapMin 20.0)
          secondaryVerticalGap = RfpSplit2V1ClampRound(SecondaryVerticalGap 2.0 verticalGapMin 20.0)
          groundGap = RfpSplit2V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpSplit2V1ClampRound(GroundWidth 12.0 12.0 24.0)
          groundLayer = RfpSplit2V1LayerOrDefault(GroundLayer "M9")

          primaryOuterLeft = 0.0
          primaryOuterBottom = 0.0
          primaryOuterRight = RfpSplit2V1Snap(outerW + 2.0 * outerLineW)
          primaryOuterTop = RfpSplit2V1Snap(outerH + 2.0 * outerLineW)
          primaryInnerLeft = outerLineW
          primaryInnerBottom = outerLineW
          primaryInnerRight = RfpSplit2V1Snap(outerLineW + outerW)
          primaryInnerTop = RfpSplit2V1Snap(outerLineW + outerH)

          secOuterW = RfpSplit2V1Snap(outerW - 2.0 * secondarySideGap)
          secInnerW = RfpSplit2V1Snap(secOuterW - 2.0 * innerLineW)
          secTotalOuterH = RfpSplit2V1Snap(outerH - secondaryBottomGap - secondaryTopGap - secondaryVerticalGap)
          RfpSplit2V1Require(secOuterW > 2.0 * innerLineW "SecOuterW must be greater than 2*InnerLineW")
          RfpSplit2V1Require(secInnerW > 0.0 "SecInnerW must be positive")
          RfpSplit2V1Require(secTotalOuterH > 4.0 * innerLineW "SecTotalOuterH must be greater than 4*InnerLineW")
          RfpSplit2V1Require(pinGap <= primaryOuterRight - 2.0 * pinSize "PinGap too large for primary")
          RfpSplit2V1Require(pinGap <= secOuterW - 2.0 * pinSize "PinGap too large for secondary")

          lowerInnerHRaw = (secTotalOuterH - 4.0 * innerLineW) / (1.0 + taperRatio)
          upperInnerHRaw = taperRatio * lowerInnerHRaw
          lowerInnerH = RfpSplit2V1Snap(lowerInnerHRaw)
          lowerOuterH = RfpSplit2V1Snap(lowerInnerH + 2.0 * innerLineW)
          upperOuterH = RfpSplit2V1Snap(secTotalOuterH - lowerOuterH)
          upperInnerH = RfpSplit2V1Snap(upperOuterH - 2.0 * innerLineW)
          RfpSplit2V1Require(lowerInnerH > 0.0 "LowerInnerH must be positive")
          RfpSplit2V1Require(upperInnerH > 0.0 "UpperInnerH must be positive")
          RfpSplit2V1Require(lowerOuterH >= 2.0 * innerLineW "LowerOuterH too small for pins")
          RfpSplit2V1Require(upperOuterH >= 2.0 * innerLineW "UpperOuterH too small for pins")

          when(EnableGroundRing
          groundInnerLeft = primaryOuterLeft - groundGap
          groundInnerRight = primaryOuterRight + groundGap
          groundInnerBottom = primaryOuterBottom - groundGap
          groundInnerTop = primaryOuterTop + groundGap
          groundOuterLeft = groundInnerLeft - groundWidth
          groundOuterRight = groundInnerRight + groundWidth
          groundOuterBottom = groundInnerBottom - groundWidth
          groundOuterTop = groundInnerTop + groundWidth
          RfpSplit2V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
          RfpSplit2V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
          RfpSplit2V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
          RfpSplit2V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
          avssCx = RfpSplit2V1Snap((groundInnerLeft + groundInnerRight) / 2.0)
          avssCy = RfpSplit2V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
          avssNet = dbCreateNet(pcCellView "AVSS")
          dbCreateTerm(avssNet "AVSS" "inputOutput")
          avssFig = RfpSplit2V1CreateRect(pcCellView list(groundLayer "pin") (avssCx - 1.0) (avssCy - 1.0) (avssCx + 1.0) (avssCy + 1.0))
          dbCreatePin(avssNet avssFig "AVSS")
          )

          RfpSplit2V1DrawBottomOpenLoop(pcCellView outerLayer primaryOuterLeft primaryOuterBottom primaryOuterRight primaryOuterTop outerLineW pinGap "Outer_P1" "Outer_P2")
          xCenter = RfpSplit2V1Snap((primaryOuterLeft + primaryOuterRight) / 2.0)
          primaryCtY0 = RfpSplit2V1Snap(primaryInnerTop + max(0.0 (outerLineW - ctPinSize) / 2.0))
          primaryCtY1 = RfpSplit2V1Snap(primaryCtY0 + ctPinSize)
          RfpSplit2V1CreatePin(pcCellView "CTP" outerLayer (xCenter - 1.0) primaryCtY0 (xCenter + 1.0) primaryCtY1)

          secOuterLeft = RfpSplit2V1Snap(primaryInnerLeft + secondarySideGap)
          secOuterRight = RfpSplit2V1Snap(primaryInnerRight - secondarySideGap)
          lowerOuterBottom = RfpSplit2V1Snap(primaryInnerBottom + secondaryBottomGap)
          lowerOuterTop = RfpSplit2V1Snap(lowerOuterBottom + lowerOuterH)
          upperOuterBottom = RfpSplit2V1Snap(lowerOuterTop + secondaryVerticalGap)
          upperOuterTop = RfpSplit2V1Snap(primaryInnerTop - secondaryTopGap)
          RfpSplit2V1Require(abs((upperOuterBottom + upperOuterH) - upperOuterTop) < 0.000001 "Secondary top-edge closure failed")
          RfpSplit2V1DrawBottomOpenLoop(pcCellView lowerLayer secOuterLeft lowerOuterBottom secOuterRight lowerOuterTop innerLineW pinGap "Inner_P1" "Inner_P2")
          xCenter = RfpSplit2V1Snap((secOuterLeft + secOuterRight) / 2.0)
          lowerCtY0 = RfpSplit2V1Snap(lowerOuterTop - innerLineW + max(0.0 (innerLineW - ctPinSize) / 2.0))
          lowerCtY1 = RfpSplit2V1Snap(lowerCtY0 + ctPinSize)
          RfpSplit2V1CreatePin(pcCellView "CTN_DOWN" lowerLayer (xCenter - 1.0) lowerCtY0 (xCenter + 1.0) lowerCtY1)

          RfpSplit2V1DrawBottomOpenLoop(pcCellView upperLayer secOuterLeft upperOuterBottom secOuterRight upperOuterTop innerLineW pinGap "Inner_P3" "Inner_P4")
          upperCtY0 = RfpSplit2V1Snap(upperOuterTop - innerLineW + max(0.0 (innerLineW - ctPinSize) / 2.0))
          upperCtY1 = RfpSplit2V1Snap(upperCtY0 + ctPinSize)
          RfpSplit2V1CreatePin(pcCellView "CTN_UP" upperLayer (xCenter - 1.0) upperCtY0 (xCenter + 1.0) upperCtY1)
        )
      )
    )
    RfpSplit2V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
