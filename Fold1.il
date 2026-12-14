; SPDX-License-Identifier: MIT
; Folded transformer with independent winding dimensions and a reversible secondary.
; Call rfpInstallFoldedXfmr1("YourScratchLib") to create RFP_FoldedXfmr1_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpFold1V1Callback()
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

procedure(RfpFold1V1CreateCdf(libName cellName)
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
        "CoreSize" "SecondaryInnerWidth" "SecondaryWidth" "SecondaryWidthReference"
        "SecondarySideLineW" "SecondaryInnerHeight" "SecondaryCenterYOffset"
        "FlipSecondaryTopBottom"
        "SecondaryLineW" "PrimaryLineW" "PrimaryInnerWidth" "PrimaryInnerHeight"
        "PrimarySecondaryGap" "PrimarySecondaryXOffset" "PrimarySecondaryYOffset" "PrimarySecondaryYSide"
        "EnableSecondaryCoil" "SecondaryLayer" "PrimaryLayer"
        "GroundGap" "GroundWidth" "GroundLayer" "EnableGroundRing"
        "UnitWidth" "UnitHeight" "M9TopHeightRatio" "APHeightRatio"
        "M9SectionGap" "APXOffset" "APYOffset" "M9LineW" "APLineW"
        "PinSpacing" "OpenGap" "PrimaryGap" "DebugDrawBBox" )
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpFold1V1Callback()
    layerChoices = list("M8" "M9" "AP")

    p = cdfCreateParam(cdf ?name "PrimaryInnerWidth" ?prompt "Primary Internal Width (X)" ?type "float" ?defValue 48.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 28.0
    p~>maxValue = 500.0
    p = cdfCreateParam(cdf ?name "PrimaryInnerHeight" ?prompt "Primary Internal Height (Y)" ?type "float" ?defValue 48.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 28.0
    p~>maxValue = 500.0
    p = cdfCreateParam(cdf ?name "SecondaryWidth" ?prompt "Secondary Horizontal Reference Width" ?type "float" ?defValue 40.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "SecondaryWidthReference" ?prompt "Secondary Width Reference" ?type "cyclic" ?defValue "Inner" ?choices list("Inner" "Outer") ?callback cb)
    p = cdfCreateParam(cdf ?name "SecondaryInnerHeight" ?prompt "Secondary Target Internal Height (Y)" ?type "float" ?defValue 40.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "SecondaryLineW" ?prompt "Secondary Top/Bottom Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "SecondarySideLineW" ?prompt "Secondary Left/Right Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "PrimaryLineW" ?prompt "Primary Line Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 4.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "SecondaryCenterYOffset" ?prompt "Secondary Center Y Offset from Primary" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    cdfCreateParam(cdf ?name "FlipSecondaryTopBottom" ?prompt "Flip Secondary Top/Bottom" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "EnableSecondaryCoil" ?prompt "Enable Secondary Coil" ?type "boolean" ?defValue t)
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

procedure(rfpInstallFoldedXfmr1(libName)
  RfpFold1V1Install(libName "RFP_FoldedXfmr1_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallFold1(libName)
  RfpFold1V1Install(libName "RFP_Fold1_v1")
)

procedure(RfpFold1V1Install(libName cellName)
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
        (EnableSecondaryCoil "boolean" t)
        (SecondaryLayer string "AP")
        (PrimaryLayer string "M9")
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing "boolean" t)
      )
      prog(()
        unless(isCallable('RfpFold1V1Snap)
          procedure(RfpFold1V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )
        unless(isCallable('RfpFold1V1ClampRound)
          procedure(RfpFold1V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpFold1V1Snap(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpFold1V1LayerOrDefault)
          procedure(RfpFold1V1LayerOrDefault(value default)
            let((legal)
              legal = list("M8" "M9" "AP")
              if(member(value legal) then value else default)
            )
          )
        )
        unless(isCallable('RfpFold1V1CreateRect)
          procedure(RfpFold1V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpFold1V1Snap(min(x0 x1)) RfpFold1V1Snap(min(y0 y1)))
                   list(RfpFold1V1Snap(max(x0 x1)) RfpFold1V1Snap(max(y0 y1)))))
          )
        )
        unless(isCallable('RfpFold1V1CreatePin)
          procedure(RfpFold1V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpFold1V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              list(net term fig)
            )
          )
        )
        unless(isCallable('RfpFold1V1CreateOpenLoop)
          procedure(RfpFold1V1CreateOpenLoop(cv layer innerLeft innerBottom innerRight innerTop sideLineW horizontalLineW pinSpacing openSide termP termN)
            let((outerLeft outerRight outerBottom outerTop center localSpacing leftGap rightGap pinSize pinY0 pinY1)
              outerLeft = innerLeft - sideLineW
              outerRight = innerRight + sideLineW
              outerBottom = innerBottom - horizontalLineW
              outerTop = innerTop + horizontalLineW
              center = (innerLeft + innerRight) / 2.0
              localSpacing = min(pinSpacing max(0.5 abs(innerRight - innerLeft)))
              leftGap = center - localSpacing / 2.0
              rightGap = center + localSpacing / 2.0
              pinSize = 2.0
              RfpFold1V1CreateRect(cv list(layer "drawing") outerLeft outerBottom innerLeft outerTop)
              RfpFold1V1CreateRect(cv list(layer "drawing") innerRight outerBottom outerRight outerTop)
              if(equal(openSide "bottom") then
                RfpFold1V1CreateRect(cv list(layer "drawing") outerLeft innerTop outerRight outerTop)
                RfpFold1V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap innerBottom)
                RfpFold1V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight innerBottom)
                pinY0 = RfpFold1V1Snap(outerBottom + max(0.0 (horizontalLineW - pinSize) / 2.0))
              else
                RfpFold1V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight innerBottom)
                RfpFold1V1CreateRect(cv list(layer "drawing") outerLeft innerTop leftGap outerTop)
                RfpFold1V1CreateRect(cv list(layer "drawing") rightGap innerTop outerRight outerTop)
                pinY0 = RfpFold1V1Snap(innerTop + max(0.0 (horizontalLineW - pinSize) / 2.0))
              )
              pinY1 = RfpFold1V1Snap(pinY0 + pinSize)
              RfpFold1V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
              RfpFold1V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
            )
          )
        )

        let((primaryInnerWidth primaryInnerHeight secondaryWidth secondaryWidthReference
              secondaryInnerWidth secondaryOuterWidth secondaryInnerHeight
              secLineW secSideLineW primaryLineW secondaryCenterYOffset minOuterWidth
              secLayer primaryLayer groundGap groundWidth groundLayer enableSecondary enableGround
              flipSecondary secondaryOpenSide
              pinSpacing ctPinSize primaryInnerHalfW
              primaryInnerLeft primaryInnerRight primaryInnerBottom primaryInnerTop
              secOuterHalfH secInnerHalfW secInnerHalfH
              secInnerLeft secInnerRight secInnerBottom secInnerTop
              secOuterBottom primaryOuterLeft primaryOuterRight primaryOuterBottom primaryOuterTop
              groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop
              groundOuterLeft groundOuterRight groundOuterBottom groundOuterTop
              secCtY0 secCtY1 primaryCtY0 primaryCtY1 avssCx avssCy avssNet avssFig)
          primaryInnerWidth = RfpFold1V1ClampRound(PrimaryInnerWidth 48.0 28.0 500.0)
          primaryInnerHeight = RfpFold1V1ClampRound(PrimaryInnerHeight 48.0 28.0 500.0)
          secondaryWidth = RfpFold1V1ClampRound(SecondaryWidth 40.0 10.0 400.0)
          secondaryWidthReference = if(member(SecondaryWidthReference list("Inner" "Outer")) then SecondaryWidthReference else "Inner")
          secondaryInnerHeight = RfpFold1V1ClampRound(SecondaryInnerHeight 40.0 2.0 400.0)
          secLineW = RfpFold1V1ClampRound(SecondaryLineW 2.0 2.0 10.0)
          secSideLineW = RfpFold1V1ClampRound(SecondarySideLineW 2.0 2.0 10.0)
          if(equal(secondaryWidthReference "Outer") then
            minOuterWidth = RfpFold1V1Snap(10.0 + 2.0 * secSideLineW)
            secondaryOuterWidth = max(secondaryWidth minOuterWidth)
            secondaryInnerWidth = RfpFold1V1Snap(secondaryOuterWidth - 2.0 * secSideLineW)
          else
            secondaryInnerWidth = secondaryWidth
            secondaryOuterWidth = RfpFold1V1Snap(secondaryInnerWidth + 2.0 * secSideLineW)
          )
          primaryLineW = RfpFold1V1ClampRound(PrimaryLineW 12.0 4.0 24.0)
          secondaryCenterYOffset = RfpFold1V1ClampRound(SecondaryCenterYOffset 0.0 -400.0 400.0)
          flipSecondary = FlipSecondaryTopBottom
          unless(flipSecondary == nil flipSecondary = t)
          secondaryOpenSide = if(flipSecondary then "bottom" else "top")
          enableSecondary = EnableSecondaryCoil
          unless(enableSecondary == nil enableSecondary = t)
          secLayer = RfpFold1V1LayerOrDefault(SecondaryLayer "AP")
          primaryLayer = RfpFold1V1LayerOrDefault(PrimaryLayer "M9")
          groundGap = RfpFold1V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpFold1V1ClampRound(GroundWidth 12.0 12.0 24.0)
          groundLayer = RfpFold1V1LayerOrDefault(GroundLayer "M9")
          enableGround = EnableGroundRing
          unless(enableGround == nil enableGround = t)
          pinSpacing = 2.0
          ctPinSize = 2.0

          ; Primary and secondary internal dimensions are independent. Both x
          ; centers are fixed at 0; only the secondary center translates in y.
          primaryInnerHalfW = RfpFold1V1Snap(primaryInnerWidth / 2.0)
          primaryInnerLeft = RfpFold1V1Snap(0.0 - primaryInnerHalfW)
          primaryInnerRight = RfpFold1V1Snap(primaryInnerHalfW)
          primaryInnerBottom = RfpFold1V1Snap(0.0 - primaryInnerHeight / 2.0)
          primaryInnerTop = RfpFold1V1Snap(primaryInnerHeight / 2.0)
          secInnerHalfW = RfpFold1V1Snap(secondaryInnerWidth / 2.0)
          secInnerHalfH = RfpFold1V1Snap(secondaryInnerHeight / 2.0)
          secOuterHalfH = RfpFold1V1Snap(secInnerHalfH + secLineW)

          secInnerLeft = RfpFold1V1Snap(0.0 - secInnerHalfW)
          secInnerRight = RfpFold1V1Snap(secInnerHalfW)
          secInnerBottom = RfpFold1V1Snap(secondaryCenterYOffset - secInnerHalfH)
          secInnerTop = RfpFold1V1Snap(secondaryCenterYOffset + secInnerHalfH)
          secOuterBottom = RfpFold1V1Snap(secondaryCenterYOffset - secOuterHalfH)
          when(enableSecondary
            RfpFold1V1CreateOpenLoop(pcCellView secLayer secInnerLeft secInnerBottom secInnerRight secInnerTop secSideLineW secLineW pinSpacing secondaryOpenSide "SEC_P" "SEC_N")
            if(flipSecondary then
              secCtY0 = RfpFold1V1Snap(secInnerTop + max(0.0 (secLineW - ctPinSize) / 2.0))
            else
              secCtY0 = RfpFold1V1Snap(secOuterBottom + max(0.0 (secLineW - ctPinSize) / 2.0))
            )
            secCtY1 = RfpFold1V1Snap(secCtY0 + ctPinSize)
            RfpFold1V1CreatePin(pcCellView "CTN" secLayer (0.0 - ctPinSize / 2.0) secCtY0 (ctPinSize / 2.0) secCtY1)
          )

          RfpFold1V1CreateOpenLoop(pcCellView primaryLayer primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop primaryLineW primaryLineW pinSpacing "bottom" "PRI_P" "PRI_N")
          primaryCtY0 = RfpFold1V1Snap(primaryInnerTop + max(0.0 (primaryLineW - ctPinSize) / 2.0))
          primaryCtY1 = RfpFold1V1Snap(primaryCtY0 + ctPinSize)
          RfpFold1V1CreatePin(pcCellView "CTP" primaryLayer (0.0 - ctPinSize / 2.0) primaryCtY0 (ctPinSize / 2.0) primaryCtY1)

          primaryOuterLeft = RfpFold1V1Snap(primaryInnerLeft - primaryLineW)
          primaryOuterRight = RfpFold1V1Snap(primaryInnerRight + primaryLineW)
          primaryOuterBottom = RfpFold1V1Snap(primaryInnerBottom - primaryLineW)
          primaryOuterTop = RfpFold1V1Snap(primaryInnerTop + primaryLineW)
          when(enableGround
            groundInnerLeft = RfpFold1V1Snap(primaryOuterLeft - groundGap)
            groundInnerRight = RfpFold1V1Snap(primaryOuterRight + groundGap)
            groundInnerBottom = RfpFold1V1Snap(primaryOuterBottom - groundGap)
            groundInnerTop = RfpFold1V1Snap(primaryOuterTop + groundGap)
            groundOuterLeft = RfpFold1V1Snap(groundInnerLeft - groundWidth)
            groundOuterRight = RfpFold1V1Snap(groundInnerRight + groundWidth)
            groundOuterBottom = RfpFold1V1Snap(groundInnerBottom - groundWidth)
            groundOuterTop = RfpFold1V1Snap(groundInnerTop + groundWidth)
            RfpFold1V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
            RfpFold1V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
            RfpFold1V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
            RfpFold1V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
            avssCx = RfpFold1V1Snap((groundInnerLeft + groundInnerRight) / 2.0)
            avssCy = RfpFold1V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
            avssNet = dbCreateNet(pcCellView "AVSS")
            dbCreateTerm(avssNet "AVSS" "inputOutput")
            avssFig = RfpFold1V1CreateRect(pcCellView list(groundLayer "pin") (avssCx - 1.0) (avssCy - 1.0) (avssCx + 1.0) (avssCy + 1.0))
            dbCreatePin(avssNet avssFig "AVSS")
          )
        )
      )
    )
    RfpFold1V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
