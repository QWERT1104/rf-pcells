; SPDX-License-Identifier: MIT
; Folded transformer with two M9 sections plus two selectable secondary layers.
; Call rfpInstallFoldedXfmr4("YourScratchLib") to create RFP_FoldedXfmr4_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpFold4V1Callback()
  "{let((grid ratioGrid)
      grid = 200.0
      ratioGrid = 1000.0

      cdfgData->UnitWidth->value = max(20.0 min(400.0 cdfgData->UnitWidth->value))
      cdfgData->UnitHeight->value = max(10.0 min(200.0 cdfgData->UnitHeight->value))
      cdfgData->M9TopHeightRatio->value = max(0.1 min(20.0 cdfgData->M9TopHeightRatio->value))
      cdfgData->LowerSectionHeightRatio->value = max(0.1 min(20.0 cdfgData->LowerSectionHeightRatio->value))
      cdfgData->UpperSectionHeightRatio->value = max(0.1 min(20.0 cdfgData->UpperSectionHeightRatio->value))
      cdfgData->M9SectionGap->value = max(1.0 min(200.0 cdfgData->M9SectionGap->value))
      cdfgData->LowerSectionXOffset->value = max(0.0 min(400.0 cdfgData->LowerSectionXOffset->value))
      cdfgData->LowerSectionYOffset->value = max(-400.0 min(400.0 cdfgData->LowerSectionYOffset->value))
      cdfgData->UpperSectionXOffset->value = max(0.0 min(400.0 cdfgData->UpperSectionXOffset->value))
      cdfgData->UpperSectionYOffset->value = max(-400.0 min(400.0 cdfgData->UpperSectionYOffset->value))
      cdfgData->M9LineW->value = max(2.0 min(10.0 cdfgData->M9LineW->value))
      cdfgData->LowerSectionLineW->value = max(2.0 min(10.0 cdfgData->LowerSectionLineW->value))
      cdfgData->UpperSectionLineW->value = max(2.0 min(10.0 cdfgData->UpperSectionLineW->value))
      cdfgData->PinSpacing->value = max(0.5 min(20.0 cdfgData->PinSpacing->value))
      cdfgData->PrimaryLineW->value = max(4.0 min(24.0 cdfgData->PrimaryLineW->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))

      cdfgData->UnitWidth->value = pcRound(cdfgData->UnitWidth->value * grid) / grid
      cdfgData->UnitHeight->value = pcRound(cdfgData->UnitHeight->value * grid) / grid
      cdfgData->M9TopHeightRatio->value = pcRound(cdfgData->M9TopHeightRatio->value * ratioGrid) / ratioGrid
      cdfgData->LowerSectionHeightRatio->value = pcRound(cdfgData->LowerSectionHeightRatio->value * ratioGrid) / ratioGrid
      cdfgData->UpperSectionHeightRatio->value = pcRound(cdfgData->UpperSectionHeightRatio->value * ratioGrid) / ratioGrid
      cdfgData->M9SectionGap->value = pcRound(cdfgData->M9SectionGap->value * grid) / grid
      cdfgData->LowerSectionXOffset->value = pcRound(cdfgData->LowerSectionXOffset->value * grid) / grid
      cdfgData->LowerSectionYOffset->value = pcRound(cdfgData->LowerSectionYOffset->value * grid) / grid
      cdfgData->UpperSectionXOffset->value = pcRound(cdfgData->UpperSectionXOffset->value * grid) / grid
      cdfgData->UpperSectionYOffset->value = pcRound(cdfgData->UpperSectionYOffset->value * grid) / grid
      cdfgData->M9LineW->value = pcRound(cdfgData->M9LineW->value * grid) / grid
      cdfgData->LowerSectionLineW->value = pcRound(cdfgData->LowerSectionLineW->value * grid) / grid
      cdfgData->UpperSectionLineW->value = pcRound(cdfgData->UpperSectionLineW->value * grid) / grid
      cdfgData->PinSpacing->value = pcRound(cdfgData->PinSpacing->value * grid) / grid
      cdfgData->PrimaryLineW->value = pcRound(cdfgData->PrimaryLineW->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpFold4V1CreateCdf(libName cellName)
  let((cell cdf cb old p selectableLayerChoices groundLayerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("UnitWidth" "UnitHeight" "M9TopHeightRatio"
                           "LowerSectionLayer" "UpperSectionLayer"
                           "LowerSectionHeightRatio" "UpperSectionHeightRatio"
                           "M9VerticalSpacingMin" "M9VerticalSpacing"
                           "M9SectionGap" "M8SectionGap"
                           "LowerSectionXOffset" "LowerSectionYOffset"
                           "UpperSectionXOffset" "UpperSectionYOffset"
                           "M9LineW" "LowerSectionLineW" "UpperSectionLineW"
                           "APHeightRatio" "M8FineHeightRatio"
                           "APXOffset" "APYOffset" "M8XOffset" "M8YOffset"
                           "APLineW" "M8LineW" "OpenGap" "PinSpacing"
                           "PrimaryLineW" "GroundGap" "GroundWidth" "GroundLayer"
                           "EnableGroundRing" "DebugDrawBBox" )
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpFold4V1Callback()
    selectableLayerChoices = list("M8" "AP")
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
    cdfCreateParam(cdf ?name "LowerSectionLayer" ?prompt "Lower Section Layer" ?type "cyclic" ?defValue "AP" ?choices selectableLayerChoices)
    cdfCreateParam(cdf ?name "UpperSectionLayer" ?prompt "Upper Section Layer" ?type "cyclic" ?defValue "M8" ?choices selectableLayerChoices)
    p = cdfCreateParam(cdf ?name "LowerSectionHeightRatio" ?prompt "Lower Section Height Ratio" ?type "float" ?defValue 1.5 ?callback cb)
    p~>minValue = 0.1
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "UpperSectionHeightRatio" ?prompt "Upper Section Height Ratio" ?type "float" ?defValue 0.25 ?callback cb)
    p~>minValue = 0.1
    p~>maxValue = 20.0
    p = cdfCreateParam(cdf ?name "M9SectionGap" ?prompt "M9 Section Metal Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "LowerSectionXOffset" ?prompt "Lower Section Symmetric X Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "LowerSectionYOffset" ?prompt "Lower Section Y Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "UpperSectionXOffset" ?prompt "Upper Section Symmetric X Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "UpperSectionYOffset" ?prompt "Upper Section Y Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = -400.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "M9LineW" ?prompt "M9 Section Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "LowerSectionLineW" ?prompt "Lower Section Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "UpperSectionLineW" ?prompt "Upper Section Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "PinSpacing" ?prompt "Pin Spacing" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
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

procedure(rfpInstallFoldedXfmr4(libName)
  RfpFold4V1Install(libName "RFP_FoldedXfmr4_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallFold4(libName)
  RfpFold4V1Install(libName "RFP_Fold4_v1")
)

procedure(RfpFold4V1Install(libName cellName)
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
        (LowerSectionLayer string "AP")
        (UpperSectionLayer string "M8")
        (LowerSectionHeightRatio float 1.5)
        (UpperSectionHeightRatio float 0.25)
        (M9SectionGap float 2.0)
        (LowerSectionXOffset float 0.0)
        (LowerSectionYOffset float 0.0)
        (UpperSectionXOffset float 0.0)
        (UpperSectionYOffset float 0.0)
        (M9LineW float 2.0)
        (LowerSectionLineW float 2.0)
        (UpperSectionLineW float 2.0)
        (PinSpacing float 2.0)
        (PrimaryLineW float 12.0)
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (EnableGroundRing "boolean" t)
        (DebugDrawBBox "boolean" nil)
      )
      prog(()
        unless(isCallable('RfpFold4V1Snap)
          procedure(RfpFold4V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )

        unless(isCallable('RfpFold4V1ClampRound)
          procedure(RfpFold4V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpFold4V1Snap(max(minVal min(maxVal v)))
            )
          )
        )

        unless(isCallable('RfpFold4V1ClampValue)
          procedure(RfpFold4V1ClampValue(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              max(minVal min(maxVal v))
            )
          )
        )

        unless(isCallable('RfpFold4V1CreateRect)
          procedure(RfpFold4V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpFold4V1Snap(min(x0 x1)) RfpFold4V1Snap(min(y0 y1)))
                   list(RfpFold4V1Snap(max(x0 x1)) RfpFold4V1Snap(max(y0 y1)))))
          )
        )

        unless(isCallable('RfpFold4V1CreatePin)
          procedure(RfpFold4V1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpFold4V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              list(net term fig)
            )
          )
        )

        unless(isCallable('RfpFold4V1CreateOpenLoop)
          procedure(RfpFold4V1CreateOpenLoop(cv layer innerLeft innerBottom innerRight innerTop lineW pinSpacing openSide termP termN)
            let((outerLeft outerRight outerBottom outerTop center localSpacing leftGap rightGap pinSize pinY0 pinY1)
              outerLeft = innerLeft - lineW
              outerRight = innerRight + lineW
              outerBottom = innerBottom - lineW
              outerTop = innerTop + lineW
              center = (innerLeft + innerRight) / 2.0
              localSpacing = min(pinSpacing max(0.5 (innerRight - innerLeft)))
              leftGap = center - localSpacing / 2.0
              rightGap = center + localSpacing / 2.0
              pinSize = 2.0

              RfpFold4V1CreateRect(cv list(layer "drawing") outerLeft outerBottom innerLeft outerTop)
              RfpFold4V1CreateRect(cv list(layer "drawing") innerRight outerBottom outerRight outerTop)

              when(equal(openSide "bottom")
                RfpFold4V1CreateRect(cv list(layer "drawing") outerLeft innerTop outerRight outerTop)
                RfpFold4V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap innerBottom)
                RfpFold4V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight innerBottom)
                pinY0 = RfpFold4V1Snap(outerBottom + max(0.0 (lineW - pinSize) / 2.0))
                pinY1 = RfpFold4V1Snap(pinY0 + pinSize)
                RfpFold4V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
                RfpFold4V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
              )
              unless(equal(openSide "bottom")
                RfpFold4V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight innerBottom)
                RfpFold4V1CreateRect(cv list(layer "drawing") outerLeft innerTop leftGap outerTop)
                RfpFold4V1CreateRect(cv list(layer "drawing") rightGap innerTop outerRight outerTop)
                pinY0 = RfpFold4V1Snap(innerTop + max(0.0 (lineW - pinSize) / 2.0))
                pinY1 = RfpFold4V1Snap(pinY0 + pinSize)
                RfpFold4V1CreatePin(cv termP layer (leftGap - pinSize) pinY0 leftGap pinY1)
                RfpFold4V1CreatePin(cv termN layer rightGap pinY0 (rightGap + pinSize) pinY1)
              )
            )
          )
        )

        unless(isCallable('RfpFold4V1DebugRect)
          procedure(RfpFold4V1DebugRect(cv name x0 y0 x1 y1)
            errset(RfpFold4V1CreateRect(cv list("prBoundary" "drawing") x0 y0 x1 y1) nil)
          )
        )

        let((unitW unitH m9TopRatio lowerRatio upperRatio m9SectionGap
              m9LineW lowerLineW upperLineW lowerXOffset lowerYOffset upperXOffset upperYOffset
              pinSpacing primaryLineW primaryGap
              lowerLayer upperLayer groundGap groundWidth groundLayer enableGround debugBBox
              legalSelectableLayers legalGroundLayers
              hM9Bottom hM9Top hLower hUpper m9BotLeft m9BotRight m9BotBottom m9BotTop
              m9TopLeft m9TopRight m9TopBottom m9TopTop lowerLeft lowerRight lowerBottom lowerTop
              upperLeft upperRight upperBottom upperTop sections section rest name layer termP termN lineW x0 y0 x1 y1 openSide
              outerLeft outerRight outerBottom outerTop mainLeft mainRight mainBottom mainTop
              primaryRefLeft primaryRefRight primaryRefBottom primaryRefTop primaryInnerLeft primaryInnerRight
              primaryInnerBottom primaryInnerTop primaryOuterLeft primaryOuterRight primaryOuterBottom primaryOuterTop
              groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop groundOuterLeft groundOuterRight
              groundOuterBottom groundOuterTop avssCx avssCy avssNet avssFig)
          unitW = RfpFold4V1ClampRound(UnitWidth 20.0 20.0 400.0)
          unitH = RfpFold4V1ClampRound(UnitHeight 10.0 10.0 200.0)
          m9TopRatio = RfpFold4V1ClampValue(M9TopHeightRatio 2.5 0.1 20.0)
          lowerRatio = RfpFold4V1ClampValue(LowerSectionHeightRatio 1.5 0.1 20.0)
          upperRatio = RfpFold4V1ClampValue(UpperSectionHeightRatio 0.25 0.1 20.0)
          m9SectionGap = RfpFold4V1ClampRound(M9SectionGap 2.0 1.0 200.0)
          lowerXOffset = RfpFold4V1ClampRound(LowerSectionXOffset 0.0 0.0 400.0)
          lowerYOffset = RfpFold4V1ClampRound(LowerSectionYOffset 0.0 -400.0 400.0)
          upperXOffset = RfpFold4V1ClampRound(UpperSectionXOffset 0.0 0.0 400.0)
          upperYOffset = RfpFold4V1ClampRound(UpperSectionYOffset 0.0 -400.0 400.0)
          m9LineW = RfpFold4V1ClampRound(M9LineW 2.0 2.0 10.0)
          lowerLineW = RfpFold4V1ClampRound(LowerSectionLineW 2.0 2.0 10.0)
          upperLineW = RfpFold4V1ClampRound(UpperSectionLineW 2.0 2.0 10.0)
          pinSpacing = RfpFold4V1ClampRound(PinSpacing 2.0 0.5 20.0)
          primaryLineW = RfpFold4V1ClampRound(PrimaryLineW 12.0 4.0 24.0)
          primaryGap = 2.0
          groundGap = RfpFold4V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpFold4V1ClampRound(GroundWidth 12.0 12.0 24.0)
          legalSelectableLayers = list("M8" "AP")
          lowerLayer = LowerSectionLayer
          unless(member(lowerLayer legalSelectableLayers)
            lowerLayer = "AP"
          )
          upperLayer = UpperSectionLayer
          unless(member(upperLayer legalSelectableLayers)
            upperLayer = "M8"
          )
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
          hM9Top = RfpFold4V1Snap(unitH * m9TopRatio)
          hLower = RfpFold4V1Snap(unitH * lowerRatio)
          hUpper = RfpFold4V1Snap(unitH * upperRatio)

          m9BotLeft = RfpFold4V1Snap(0.0 - unitW / 2.0)
          m9BotRight = RfpFold4V1Snap(unitW / 2.0)
          m9BotBottom = 0.0
          m9BotTop = RfpFold4V1Snap(hM9Bottom)
          m9TopLeft = m9BotLeft
          m9TopRight = m9BotRight
          m9TopBottom = RfpFold4V1Snap(m9BotTop + m9SectionGap + m9LineW + m9LineW)
          m9TopTop = RfpFold4V1Snap(m9TopBottom + hM9Top)
          lowerLeft = RfpFold4V1Snap(m9BotLeft - lowerXOffset)
          lowerRight = RfpFold4V1Snap(m9BotRight + lowerXOffset)
          lowerBottom = RfpFold4V1Snap(m9BotBottom + lowerYOffset)
          lowerTop = RfpFold4V1Snap(lowerBottom + hLower)
          upperLeft = RfpFold4V1Snap(m9TopLeft - upperXOffset)
          upperRight = RfpFold4V1Snap(m9TopRight + upperXOffset)
          upperTop = RfpFold4V1Snap(m9TopTop + upperYOffset)
          upperBottom = RfpFold4V1Snap(upperTop - hUpper)

          sections = list(
            list("M9_bottom" "M9" "SEC_M9_BOT_P" "SEC_M9_BOT_N" m9LineW m9BotLeft m9BotBottom m9BotRight m9BotTop)
            list("M9_top" "M9" "SEC_M9_TOP_P" "SEC_M9_TOP_N" m9LineW m9TopLeft m9TopBottom m9TopRight m9TopTop)
            list("Lower_select" lowerLayer "SEC_LOWER_P" "SEC_LOWER_N" lowerLineW lowerLeft lowerBottom lowerRight lowerTop)
            list("Upper_select" upperLayer "SEC_UPPER_P" "SEC_UPPER_N" upperLineW upperLeft upperBottom upperRight upperTop)
          )

          mainLeft = nil
          mainRight = nil
          mainBottom = nil
          mainTop = nil
          primaryRefLeft = nil
          primaryRefRight = nil
          primaryRefBottom = nil
          primaryRefTop = nil
          foreach(section sections
            name = car(section)
            layer = cadr(section)
            termP = caddr(section)
            termN = cadddr(section)
            rest = cddddr(section)
            lineW = car(rest)
            x0 = cadr(rest)
            y0 = caddr(rest)
            x1 = cadddr(rest)
            y1 = car(cddddr(rest))
            openSide = "top"
            when(equal(name "Upper_select")
              openSide = "bottom"
            )
            RfpFold4V1CreateOpenLoop(pcCellView layer x0 y0 x1 y1 lineW pinSpacing openSide termP termN)
            outerLeft = RfpFold4V1Snap(x0 - lineW)
            outerRight = RfpFold4V1Snap(x1 + lineW)
            outerBottom = RfpFold4V1Snap(y0 - lineW)
            outerTop = RfpFold4V1Snap(y1 + lineW)
            if(mainLeft then mainLeft = min(mainLeft outerLeft) else mainLeft = outerLeft)
            if(mainRight then mainRight = max(mainRight outerRight) else mainRight = outerRight)
            if(mainBottom then mainBottom = min(mainBottom outerBottom) else mainBottom = outerBottom)
            if(mainTop then mainTop = max(mainTop outerTop) else mainTop = outerTop)
            when(equal(name "M9_bottom") || equal(name "M9_top")
              if(primaryRefLeft then primaryRefLeft = min(primaryRefLeft outerLeft) else primaryRefLeft = outerLeft)
              if(primaryRefRight then primaryRefRight = max(primaryRefRight outerRight) else primaryRefRight = outerRight)
              if(primaryRefBottom then primaryRefBottom = min(primaryRefBottom outerBottom) else primaryRefBottom = outerBottom)
              if(primaryRefTop then primaryRefTop = max(primaryRefTop outerTop) else primaryRefTop = outerTop)
            )
            when(debugBBox
              RfpFold4V1DebugRect(pcCellView name x0 y0 x1 y1)
            )
          )

          primaryInnerLeft = RfpFold4V1Snap(primaryRefLeft - primaryGap)
          primaryInnerRight = RfpFold4V1Snap(primaryRefRight + primaryGap)
          primaryInnerBottom = RfpFold4V1Snap(primaryRefBottom - primaryGap)
          primaryInnerTop = RfpFold4V1Snap(primaryRefTop + primaryGap)
          RfpFold4V1CreateOpenLoop(pcCellView "M9" primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop primaryLineW pinSpacing "bottom" "Outer_P1" "Outer_P2")
          primaryOuterLeft = RfpFold4V1Snap(primaryInnerLeft - primaryLineW)
          primaryOuterRight = RfpFold4V1Snap(primaryInnerRight + primaryLineW)
          primaryOuterBottom = RfpFold4V1Snap(primaryInnerBottom - primaryLineW)
          primaryOuterTop = RfpFold4V1Snap(primaryInnerTop + primaryLineW)
          mainLeft = min(mainLeft primaryOuterLeft)
          mainRight = max(mainRight primaryOuterRight)
          mainBottom = min(mainBottom primaryOuterBottom)
          mainTop = max(mainTop primaryOuterTop)

          when(debugBBox
            RfpFold4V1DebugRect(pcCellView "primary_inner_fixed2_from_m9_only" primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop)
            RfpFold4V1DebugRect(pcCellView "overall_non_ground" mainLeft mainBottom mainRight mainTop)
            when(min(lowerRight + lowerLineW upperRight + upperLineW) > max(lowerLeft - lowerLineW upperLeft - upperLineW) &&
                 min(lowerTop + lowerLineW upperTop + upperLineW) > max(lowerBottom - lowerLineW upperBottom - upperLineW)
              RfpFold4V1DebugRect(pcCellView "overlap_lower_upper_select"
                max(lowerLeft - lowerLineW upperLeft - upperLineW) max(lowerBottom - lowerLineW upperBottom - upperLineW)
                min(lowerRight + lowerLineW upperRight + upperLineW) min(lowerTop + lowerLineW upperTop + upperLineW))
            )
          )

          when(enableGround
            groundInnerLeft = RfpFold4V1Snap(mainLeft - groundGap)
            groundInnerRight = RfpFold4V1Snap(mainRight + groundGap)
            groundInnerBottom = RfpFold4V1Snap(mainBottom - groundGap)
            groundInnerTop = RfpFold4V1Snap(mainTop + groundGap)
            groundOuterLeft = RfpFold4V1Snap(groundInnerLeft - groundWidth)
            groundOuterRight = RfpFold4V1Snap(groundInnerRight + groundWidth)
            groundOuterBottom = RfpFold4V1Snap(groundInnerBottom - groundWidth)
            groundOuterTop = RfpFold4V1Snap(groundInnerTop + groundWidth)
            RfpFold4V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
            RfpFold4V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
            RfpFold4V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
            RfpFold4V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
            avssCx = RfpFold4V1Snap((groundInnerLeft + groundInnerRight) / 2.0)
            avssCy = RfpFold4V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
            avssNet = dbCreateNet(pcCellView "AVSS")
            dbCreateTerm(avssNet "AVSS" "inputOutput")
            avssFig = RfpFold4V1CreateRect(pcCellView list(groundLayer "pin") (avssCx - 1.0) (avssCy - 1.0) (avssCx + 1.0) (avssCy + 1.0))
            dbCreatePin(avssNet avssFig "AVSS")
          )
        )
      )
    )
    RfpFold4V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
