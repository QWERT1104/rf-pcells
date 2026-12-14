; SPDX-License-Identifier: MIT
; Folded transformer with two M9 secondary sections and one AP section.
; Call rfpInstallFoldedXfmr3("YourScratchLib") to create RFP_FoldedXfmr3_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpFold3V1Callback()
  "{let((grid ratioGrid)
      grid = 200.0
      ratioGrid = 1000.0

      cdfgData->UnitWidth->value = max(20.0 min(400.0 cdfgData->UnitWidth->value))
      cdfgData->UnitHeight->value = max(10.0 min(200.0 cdfgData->UnitHeight->value))
      cdfgData->M9TopHeightRatio->value = max(0.1 min(20.0 cdfgData->M9TopHeightRatio->value))
      cdfgData->APHeightRatio->value = max(0.1 min(20.0 cdfgData->APHeightRatio->value))
      cdfgData->M9SectionGap->value = max(1.0 min(200.0 cdfgData->M9SectionGap->value))
      cdfgData->APXOffset->value = max(-20.0 min(400.0 cdfgData->APXOffset->value))
      cdfgData->APYOffset->value = max(-400.0 min(400.0 cdfgData->APYOffset->value))
      cdfgData->M9LineW->value = max(2.0 min(10.0 cdfgData->M9LineW->value))
      cdfgData->APLineW->value = max(2.0 min(10.0 cdfgData->APLineW->value))
      cdfgData->PinSpacing->value = max(0.5 min(20.0 cdfgData->PinSpacing->value))
      cdfgData->PrimaryLineW->value = max(4.0 min(24.0 cdfgData->PrimaryLineW->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))

      cdfgData->UnitWidth->value = pcRound(cdfgData->UnitWidth->value * grid) / grid
      cdfgData->UnitHeight->value = pcRound(cdfgData->UnitHeight->value * grid) / grid
      cdfgData->M9TopHeightRatio->value = pcRound(cdfgData->M9TopHeightRatio->value * ratioGrid) / ratioGrid
      cdfgData->APHeightRatio->value = pcRound(cdfgData->APHeightRatio->value * ratioGrid) / ratioGrid
      cdfgData->M9SectionGap->value = pcRound(cdfgData->M9SectionGap->value * grid) / grid
      cdfgData->APXOffset->value = pcRound(cdfgData->APXOffset->value * grid) / grid
      cdfgData->APYOffset->value = pcRound(cdfgData->APYOffset->value * grid) / grid
      cdfgData->M9LineW->value = pcRound(cdfgData->M9LineW->value * grid) / grid
      cdfgData->APLineW->value = pcRound(cdfgData->APLineW->value * grid) / grid
      cdfgData->PinSpacing->value = pcRound(cdfgData->PinSpacing->value * grid) / grid
      cdfgData->PrimaryLineW->value = pcRound(cdfgData->PrimaryLineW->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpFold3V1CreateCdf(libName cellName)
  let((cell cdf cb old p groundLayerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("UnitWidth" "UnitHeight" "M9TopHeightRatio" "APHeightRatio"
                           "M9VerticalSpacingMin" "M9VerticalSpacing" "M9SectionGap"
                           "APXOffset" "APYOffset" "M9LineW" "APLineW" "OpenGap"
                           "PinSpacing" "PrimaryLineW" "GroundGap" "GroundWidth"
                           "GroundLayer" "EnableGroundRing" "DebugDrawBBox"
                           )
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpFold3V1Callback()
    groundLayerChoices = list("M8" "M9" "AP")

    p = cdfCreateParam(cdf ?name "UnitWidth" ?prompt "Unit Section Internal Width" ?type "float" ?defValue 20.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "UnitHeight" ?prompt "Unit Section Internal Height" ?type "float" ?defValue 10.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "M9TopHeightRatio" ?prompt "M9 Top Height Ratio" ?type "float" ?defValue 2.5 ?callback cb)
    p~>minValue = 0.1
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "APHeightRatio" ?prompt "AP Height Ratio" ?type "float" ?defValue 1.5 ?callback cb)
    p~>minValue = 0.1
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "M9SectionGap" ?prompt "M9 Section Metal Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "APXOffset" ?prompt "AP Symmetric X Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "APYOffset" ?prompt "AP Y Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "M9LineW" ?prompt "M9 Section Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "APLineW" ?prompt "AP Section Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "PinSpacing" ?prompt "Pin Spacing / Loop Open Gap" ?type "float" ?defValue 0.5 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.5
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "PrimaryLineW" ?prompt "Primary Line Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 4.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundGap" ?prompt "Ground Ring Gap" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "Ground Ring Layer" ?type "cyclic" ?defValue "M9" ?choices groundLayerChoices)
    cdfCreateParam(cdf ?name "EnableGroundRing" ?prompt "Enable Ground Ring" ?type "boolean" ?defValue t)
    cdfCreateParam(cdf ?name "DebugDrawBBox" ?prompt "Debug Draw BBox" ?type "boolean" ?defValue nil)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallFoldedXfmr3(libName)
  RfpFold3V1Install(libName "RFP_FoldedXfmr3_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallFold3(libName)
  RfpFold3V1Install(libName "RFP_Fold3_v1")
)

procedure(RfpFold3V1Install(libName cellName)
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
        (UnitWidth float 20.0)
        (UnitHeight float 10.0)
        (M9TopHeightRatio float 2.5)
        (APHeightRatio float 1.5)
        (M9SectionGap float 2.0)
        (APXOffset float 0.0)
        (APYOffset float 0.0)
        (M9LineW float 2.0)
        (APLineW float 2.0)
        (PinSpacing float 0.5)
        (PrimaryLineW float 12.0)
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing "boolean" t)
        (DebugDrawBBox "boolean" nil)
      )
      prog(()
        unless(isCallable('RfpFold3V1Snap)
          procedure(RfpFold3V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )

        unless(isCallable('RfpFold3V1ClampRound)
          procedure(RfpFold3V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpFold3V1Snap(max(minVal min(maxVal v)))
            )
          )
        )

        unless(isCallable('RfpFold3V1ClampValue)
          procedure(RfpFold3V1ClampValue(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              max(minVal min(maxVal v))
            )
          )
        )

        unless(isCallable('RfpFold3V1CreateRect)
          procedure(RfpFold3V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpFold3V1Snap(min(x0 x1)) RfpFold3V1Snap(min(y0 y1)))
                   list(RfpFold3V1Snap(max(x0 x1)) RfpFold3V1Snap(max(y0 y1)))))
          )
        )

        unless(isCallable('RfpFold3V1CreatePin)
          procedure(RfpFold3V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpFold3V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              list(net term fig)
            )
          )
        )

        unless(isCallable('RfpFold3V1CreateOpenLoop)
          procedure(RfpFold3V1CreateOpenLoop(cv layer innerLeft innerBottom innerRight innerTop lineW pinSpacing openSide termP termN)
            let((outerLeft outerRight outerBottom outerTop center localSpacing leftGap rightGap pinSize pinY0 pinY1)
              outerLeft = innerLeft - lineW
              outerRight = innerRight + lineW
              outerBottom = innerBottom - lineW
              outerTop = innerTop + lineW
              center = (innerLeft + innerRight) / 2.0
              localSpacing = min(pinSpacing max(0.5 abs(innerRight - innerLeft)))
              leftGap = center - localSpacing / 2.0
              rightGap = center + localSpacing / 2.0
              pinSize = 2.0

              RfpFold3V1CreateRect(cv list(layer "drawing") outerLeft outerBottom innerLeft outerTop)
              RfpFold3V1CreateRect(cv list(layer "drawing") innerRight outerBottom outerRight outerTop)

              when(equal(openSide "bottom")
                RfpFold3V1CreateRect(cv list(layer "drawing") outerLeft innerTop outerRight outerTop)
                RfpFold3V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap innerBottom)
                RfpFold3V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight innerBottom)
                pinY0 = RfpFold3V1Snap(outerBottom + max(0.0 (lineW - pinSize) / 2.0))
                pinY1 = RfpFold3V1Snap(pinY0 + pinSize)
                RfpFold3V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
                RfpFold3V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
              )
              unless(equal(openSide "bottom")
                RfpFold3V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight innerBottom)
                RfpFold3V1CreateRect(cv list(layer "drawing") outerLeft innerTop leftGap outerTop)
                RfpFold3V1CreateRect(cv list(layer "drawing") rightGap innerTop outerRight outerTop)
                pinY0 = RfpFold3V1Snap(innerTop + max(0.0 (lineW - pinSize) / 2.0))
                pinY1 = RfpFold3V1Snap(pinY0 + pinSize)
                RfpFold3V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
                RfpFold3V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
              )
            )
          )
        )

        unless(isCallable('RfpFold3V1DebugRect)
          procedure(RfpFold3V1DebugRect(cv name x0 y0 x1 y1)
            ; Debug drawings are intentionally best-effort and gated off by default.
            errset(RfpFold3V1CreateRect(cv list("prBoundary" "drawing") x0 y0 x1 y1) nil)
          )
        )

        let((unitW unitH m9TopRatio apRatio m9SectionGap m9LineW apLineW
              apXOffset apYOffset pinSpacing primaryLineW primaryGap groundGap groundWidth
              groundLayer enableGround debugBBox legalGroundLayers hM9Bottom hM9Top hAP
              m9BotLeft m9BotRight m9BotBottom m9BotTop m9TopLeft m9TopRight m9TopBottom m9TopTop
              apLeft apRight apBottom apTop sections section rest name layer bit termP termN lineW x0 y0 x1 y1
              outerLeft outerRight outerNormLeft outerNormRight outerBottom outerTop mainLeft mainRight mainBottom mainTop
              m9MetalLeft m9MetalRight m9MetalBottom m9MetalTop primaryInnerLeft primaryInnerRight
              primaryInnerBottom primaryInnerTop primaryOuterLeft primaryOuterRight primaryOuterBottom primaryOuterTop
              primaryCtCx primaryCtY0 primaryCtY1
              groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop groundOuterLeft groundOuterRight
              groundOuterBottom groundOuterTop avssCx avssCy avssNet avssFig)
          unitW = RfpFold3V1ClampRound(UnitWidth 20.0 20.0 400.0)
          unitH = RfpFold3V1ClampRound(UnitHeight 10.0 10.0 200.0)
          m9TopRatio = RfpFold3V1ClampValue(M9TopHeightRatio 2.5 0.1 20.0)
          apRatio = RfpFold3V1ClampValue(APHeightRatio 1.5 0.1 20.0)
          m9SectionGap = RfpFold3V1ClampRound(M9SectionGap 2.0 1.0 200.0)
          apXOffset = RfpFold3V1ClampRound(APXOffset 0.0 -20.0 400.0)
          apYOffset = RfpFold3V1ClampRound(APYOffset 0.0 -400.0 400.0)
          m9LineW = RfpFold3V1ClampRound(M9LineW 2.0 2.0 10.0)
          apLineW = RfpFold3V1ClampRound(APLineW 2.0 2.0 10.0)
          pinSpacing = RfpFold3V1ClampRound(PinSpacing 0.5 0.5 20.0)
          primaryLineW = RfpFold3V1ClampRound(PrimaryLineW 12.0 4.0 24.0)
          primaryGap = 2.0
          groundGap = RfpFold3V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpFold3V1ClampRound(GroundWidth 12.0 12.0 24.0)
          legalGroundLayers = list("M8" "M9" "AP")
          groundLayer = GroundLayer
          unless(member(groundLayer legalGroundLayers)
            groundLayer = "M9"
          )
          enableGround = EnableGroundRing
          unless(enableGround == nil
            enableGround = t
          )
          debugBBox = DebugDrawBBox

          hM9Bottom = unitH
          hM9Top = RfpFold3V1Snap(unitH * m9TopRatio)
          hAP = RfpFold3V1Snap(unitH * apRatio)

          m9BotLeft = RfpFold3V1Snap(0.0 - unitW / 2.0)
          m9BotRight = RfpFold3V1Snap(unitW / 2.0)
          m9BotBottom = 0.0
          m9BotTop = RfpFold3V1Snap(hM9Bottom)
          m9TopLeft = m9BotLeft
          m9TopRight = m9BotRight
          m9TopBottom = RfpFold3V1Snap(m9BotTop + m9SectionGap + 2.0 * m9LineW)
          m9TopTop = RfpFold3V1Snap(m9TopBottom + hM9Top)
          apLeft = RfpFold3V1Snap(0.0 - unitW / 2.0 - apXOffset)
          apRight = RfpFold3V1Snap(unitW / 2.0 + apXOffset)
          apBottom = RfpFold3V1Snap(apYOffset)
          apTop = RfpFold3V1Snap(apBottom + hAP)

          sections = list(
            list("M9_bottom" "M9" 0 "SEC_M9_BOT_P" "SEC_M9_BOT_N" m9LineW m9BotLeft m9BotBottom m9BotRight m9BotTop)
            list("M9_top" "M9" 1 "SEC_M9_TOP_P" "SEC_M9_TOP_N" m9LineW m9TopLeft m9TopBottom m9TopRight m9TopTop)
            list("AP" "AP" 2 "SEC_AP_P" "SEC_AP_N" apLineW apLeft apBottom apRight apTop)
          )

          mainLeft = nil
          mainRight = nil
          mainBottom = nil
          mainTop = nil
          m9MetalLeft = nil
          m9MetalRight = nil
          m9MetalBottom = nil
          m9MetalTop = nil
          foreach(section sections
            name = car(section)
            layer = cadr(section)
            bit = caddr(section)
            termP = cadddr(section)
            rest = cddddr(section)
            termN = car(rest)
            lineW = cadr(rest)
            x0 = caddr(rest)
            y0 = cadddr(rest)
            x1 = car(cddddr(rest))
            y1 = cadr(cddddr(rest))
            RfpFold3V1CreateOpenLoop(pcCellView layer x0 y0 x1 y1 lineW pinSpacing "top" termP termN)
            outerLeft = RfpFold3V1Snap(x0 - lineW)
            outerRight = RfpFold3V1Snap(x1 + lineW)
            outerNormLeft = min(outerLeft outerRight)
            outerNormRight = max(outerLeft outerRight)
            outerBottom = RfpFold3V1Snap(y0 - lineW)
            outerTop = RfpFold3V1Snap(y1 + lineW)
            if(mainLeft then mainLeft = min(mainLeft outerNormLeft) else mainLeft = outerNormLeft)
            if(mainRight then mainRight = max(mainRight outerNormRight) else mainRight = outerNormRight)
            if(mainBottom then mainBottom = min(mainBottom outerBottom) else mainBottom = outerBottom)
            if(mainTop then mainTop = max(mainTop outerTop) else mainTop = outerTop)
            when(equal(layer "M9")
              if(m9MetalLeft then m9MetalLeft = min(m9MetalLeft outerNormLeft) else m9MetalLeft = outerNormLeft)
              if(m9MetalRight then m9MetalRight = max(m9MetalRight outerNormRight) else m9MetalRight = outerNormRight)
              if(m9MetalBottom then m9MetalBottom = min(m9MetalBottom outerBottom) else m9MetalBottom = outerBottom)
              if(m9MetalTop then m9MetalTop = max(m9MetalTop outerTop) else m9MetalTop = outerTop)
            )
            when(debugBBox
              RfpFold3V1DebugRect(pcCellView name x0 y0 x1 y1)
            )
          )

          primaryInnerLeft = RfpFold3V1Snap(m9MetalLeft - primaryGap)
          primaryInnerRight = RfpFold3V1Snap(m9MetalRight + primaryGap)
          primaryInnerBottom = RfpFold3V1Snap(m9MetalBottom - primaryGap)
          primaryInnerTop = RfpFold3V1Snap(m9MetalTop + primaryGap)
          RfpFold3V1CreateOpenLoop(pcCellView "M9" primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop primaryLineW pinSpacing "bottom" "Outer_P1" "Outer_P2")
          primaryOuterLeft = RfpFold3V1Snap(primaryInnerLeft - primaryLineW)
          primaryOuterRight = RfpFold3V1Snap(primaryInnerRight + primaryLineW)
          primaryOuterBottom = RfpFold3V1Snap(primaryInnerBottom - primaryLineW)
          primaryOuterTop = RfpFold3V1Snap(primaryInnerTop + primaryLineW)
          primaryCtCx = RfpFold3V1Snap((primaryInnerLeft + primaryInnerRight) / 2.0)
          primaryCtY0 = RfpFold3V1Snap(primaryInnerTop + max(0.0 (primaryLineW - 2.0) / 2.0))
          primaryCtY1 = RfpFold3V1Snap(primaryCtY0 + 2.0)
          RfpFold3V1CreatePin(pcCellView "CT" "M9" (primaryCtCx - 1.0) primaryCtY0 (primaryCtCx + 1.0) primaryCtY1)
          mainLeft = min(mainLeft primaryOuterLeft)
          mainRight = max(mainRight primaryOuterRight)
          mainBottom = min(mainBottom primaryOuterBottom)
          mainTop = max(mainTop primaryOuterTop)

          when(debugBBox
            RfpFold3V1DebugRect(pcCellView "primary_inner_fixed2_from_m9" primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop)
            RfpFold3V1DebugRect(pcCellView "overall_non_ground" mainLeft mainBottom mainRight mainTop)
            when(min(apRight m9BotRight) > max(apLeft m9BotLeft) && min(apTop m9BotTop) > max(apBottom m9BotBottom)
              RfpFold3V1DebugRect(pcCellView "overlap_ap_m9_bottom"
                max(apLeft m9BotLeft) max(apBottom m9BotBottom) min(apRight m9BotRight) min(apTop m9BotTop))
            )
            when(min(apRight m9TopRight) > max(apLeft m9TopLeft) && min(apTop m9TopTop) > max(apBottom m9TopBottom)
              RfpFold3V1DebugRect(pcCellView "overlap_ap_m9_top"
                max(apLeft m9TopLeft) max(apBottom m9TopBottom) min(apRight m9TopRight) min(apTop m9TopTop))
            )
          )

          when(enableGround
            groundInnerLeft = RfpFold3V1Snap(primaryOuterLeft - groundGap)
            groundInnerRight = RfpFold3V1Snap(primaryOuterRight + groundGap)
            groundInnerBottom = RfpFold3V1Snap(primaryOuterBottom - groundGap)
            groundInnerTop = RfpFold3V1Snap(primaryOuterTop + groundGap)
            groundOuterLeft = RfpFold3V1Snap(groundInnerLeft - groundWidth)
            groundOuterRight = RfpFold3V1Snap(groundInnerRight + groundWidth)
            groundOuterBottom = RfpFold3V1Snap(groundInnerBottom - groundWidth)
            groundOuterTop = RfpFold3V1Snap(groundInnerTop + groundWidth)
            RfpFold3V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
            RfpFold3V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
            RfpFold3V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
            RfpFold3V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
            avssCx = RfpFold3V1Snap((groundInnerLeft + groundInnerRight) / 2.0)
            avssCy = RfpFold3V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
            avssNet = dbCreateNet(pcCellView "AVSS")
            dbCreateTerm(avssNet "AVSS" "inputOutput")
            avssFig = RfpFold3V1CreateRect(pcCellView list(groundLayer "pin") (avssCx - 1.0) (avssCy - 1.0) (avssCx + 1.0) (avssCy + 1.0))
            dbCreatePin(avssNet avssFig "AVSS")
          )
        )
      )
    )
    RfpFold3V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
