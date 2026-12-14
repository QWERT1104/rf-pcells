; SPDX-License-Identifier: MIT
; Rectangular magnetically tunable inductor with four secondary loops.
; Call rfpInstallRectangularTuned4("YourScratchLib") to create RFP_RectangularTuned4_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpRect4V1Callback()
  "{let((grid)
      grid = 200.0
      cdfgData->SecInnerW->value = max(20.0 min(400.0 cdfgData->SecInnerW->value))
      cdfgData->SecInnerH->value = max(10.0 min(200.0 cdfgData->SecInnerH->value))
      cdfgData->FineM9HRatio->value = max(1.0 min(8.0 cdfgData->FineM9HRatio->value))
      cdfgData->CoarseSelHRatio->value = max(1.0 min(8.0 cdfgData->CoarseSelHRatio->value))
      cdfgData->CoarseM9HRatio->value = max(1.0 min(8.0 cdfgData->CoarseM9HRatio->value))
      cdfgData->SecLineW->value = max(2.0 min(10.0 cdfgData->SecLineW->value))
      cdfgData->SecSpacing->value = max(0.0 min(50.0 cdfgData->SecSpacing->value))
      cdfgData->XOffset->value = max(0.0 min(200.0 cdfgData->XOffset->value))
      cdfgData->YOffset->value = max(0.0 min(200.0 cdfgData->YOffset->value))
      cdfgData->PriLineW->value = max(4.0 min(24.0 cdfgData->PriLineW->value))
      cdfgData->OpenGap->value = max(2.0 min(12.0 cdfgData->OpenGap->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))

      cdfgData->SecInnerW->value = pcRound(cdfgData->SecInnerW->value * grid) / grid
      cdfgData->SecInnerH->value = pcRound(cdfgData->SecInnerH->value * grid) / grid
      cdfgData->SecLineW->value = pcRound(cdfgData->SecLineW->value * grid) / grid
      cdfgData->SecSpacing->value = pcRound(cdfgData->SecSpacing->value * grid) / grid
      cdfgData->XOffset->value = pcRound(cdfgData->XOffset->value * grid) / grid
      cdfgData->YOffset->value = pcRound(cdfgData->YOffset->value * grid) / grid
      cdfgData->PriLineW->value = pcRound(cdfgData->PriLineW->value * grid) / grid
      cdfgData->OpenGap->value = pcRound(cdfgData->OpenGap->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpRect4V1CreateCdf(libName cellName)
  let((cell cdf cb old p layerChoices groundLayerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("SecInnerW" "SecInnerH" "FineM9HRatio" "CoarseSelHRatio"
                           "CoarseM9HRatio" "SelectableLayer" "SecLineW" "SecSpacing"
                           "SelLayerYOffset" "XOffset" "YOffset" "PriLineW" "OpenGap"
                           "GroundGap" "GroundWidth" "GroundLayer" "DebugLabels")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpRect4V1Callback()
    layerChoices = list("AP" "M8")
    groundLayerChoices = list("M8" "M9" "AP")

    p = cdfCreateParam(cdf ?name "SecInnerW" ?prompt "Smallest Section Internal Width" ?type "float" ?defValue 38.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "SecInnerH" ?prompt "Smallest Section Internal Height" ?type "float" ?defValue 18.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "FineM9HRatio" ?prompt "Fine M9 Height Ratio" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 8.0
    p = cdfCreateParam(cdf ?name "CoarseSelHRatio" ?prompt "Coarse Selectable Height Ratio" ?type "float" ?defValue 1.333333 ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 8.0
    p = cdfCreateParam(cdf ?name "CoarseM9HRatio" ?prompt "Coarse M9 Height Ratio" ?type "float" ?defValue 2.666667 ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 8.0
    cdfCreateParam(cdf ?name "SelectableLayer" ?prompt "Selectable Secondary Layer" ?type "cyclic" ?defValue "AP" ?choices layerChoices)
    p = cdfCreateParam(cdf ?name "SecLineW" ?prompt "Secondary Metal Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "SecSpacing" ?prompt "Section Edge Spacing" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.0
    p~>maxValue = 50.0
    p = cdfCreateParam(cdf ?name "XOffset" ?prompt "Selectable Layer X Offset" ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "YOffset" ?prompt "Selectable Layer Y Offset" ?type "float" ?defValue 0.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "PriLineW" ?prompt "Primary Metal Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 4.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "OpenGap" ?prompt "Loop Open Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "GroundGap" ?prompt "Ground Ring Gap" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "Ground Ring Layer" ?type "cyclic" ?defValue "M9" ?choices groundLayerChoices)
    cdfCreateParam(cdf ?name "DebugLabels" ?prompt "Debug Labels" ?type "boolean" ?defValue nil)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallRectangularTuned4(libName)
  RfpRect4V1Install(libName "RFP_RectangularTuned4_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallRect4(libName)
  RfpRect4V1Install(libName "RFP_Rect4_v1")
)

procedure(RfpRect4V1Install(libName cellName)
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
        (SecInnerW float 38.0)
        (SecInnerH float 18.0)
        (FineM9HRatio float 2.0)
        (CoarseSelHRatio float 1.333333)
        (CoarseM9HRatio float 2.666667)
        (SelectableLayer string "AP")
        (SecLineW float 2.0)
        (SecSpacing float 2.0)
        (XOffset float 4.0)
        (YOffset float 0.0)
        (PriLineW float 12.0)
        (OpenGap float 2.0)
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (DebugLabels "boolean" nil)
      )
      prog(()
        unless(isCallable('RfpRect4V1Snap)
          procedure(RfpRect4V1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )

        unless(isCallable('RfpRect4V1ClampRound)
          procedure(RfpRect4V1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpRect4V1Snap(max(minVal min(maxVal v)))
            )
          )
        )

        unless(isCallable('RfpRect4V1ClampValue)
          procedure(RfpRect4V1ClampValue(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              max(minVal min(maxVal v))
            )
          )
        )

        unless(isCallable('RfpRect4V1CreateRect)
          procedure(RfpRect4V1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpRect4V1Snap(min(x0 x1)) RfpRect4V1Snap(min(y0 y1)))
                   list(RfpRect4V1Snap(max(x0 x1)) RfpRect4V1Snap(max(y0 y1)))))
          )
        )

        unless(isCallable('RfpRect4V1CreateLabel)
          procedure(RfpRect4V1CreateLabel(cv layer text x y labelHeight)
            when(text
              car(errset(dbCreateLabel(
                cv list(layer "label") list(RfpRect4V1Snap(x) RfpRect4V1Snap(y))
                text "centerCenter" "R0" "roman" max(0.25 labelHeight)
              ) nil))
            )
          )
        )

        unless(isCallable('RfpRect4V1CreatePin)
          procedure(RfpRect4V1CreatePin(cv termName layer x0 y0 x1 y1 labelText labelX labelY labelHeight)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpRect4V1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              RfpRect4V1CreateLabel(cv layer labelText labelX labelY labelHeight)
              list(net term fig)
            )
          )
        )

        unless(isCallable('RfpRect4V1CreateOpenLoop)
          procedure(RfpRect4V1CreateOpenLoop(cv layer innerLeft innerBottom innerRight innerTop lineW openGap openSide termLeft termRight labelLeft labelRight)
            let((outerLeft outerRight outerBottom outerTop center leftGap rightGap pinLabelH pinSize pinY0 pinY1)
              outerLeft = innerLeft - lineW
              outerRight = innerRight + lineW
              outerBottom = innerBottom - lineW
              outerTop = innerTop + lineW
              center = (innerLeft + innerRight) / 2.0
              leftGap = center - openGap / 2.0
              rightGap = center + openGap / 2.0
              pinSize = 2.0
              ; Keep text small so required visual pin labels do not expand the
              ; PCell bbox beyond the generated metal geometry.
              pinLabelH = 0.5

              RfpRect4V1CreateRect(cv list(layer "drawing") outerLeft outerBottom innerLeft outerTop)
              RfpRect4V1CreateRect(cv list(layer "drawing") innerRight outerBottom outerRight outerTop)

              when(equal(openSide "top")
                RfpRect4V1CreateRect(cv list(layer "drawing") outerLeft outerBottom outerRight innerBottom)
                RfpRect4V1CreateRect(cv list(layer "drawing") outerLeft innerTop leftGap outerTop)
                RfpRect4V1CreateRect(cv list(layer "drawing") rightGap innerTop outerRight outerTop)
                pinY0 = RfpRect4V1Snap(innerTop + max(0.0 (lineW - pinSize) / 2.0))
                pinY1 = RfpRect4V1Snap(pinY0 + pinSize)
                RfpRect4V1CreatePin(cv termLeft layer (leftGap - pinSize) pinY0 leftGap pinY1 labelLeft (leftGap - pinSize / 2.0) (pinY0 + pinSize / 2.0) pinLabelH)
                RfpRect4V1CreatePin(cv termRight layer rightGap pinY0 (rightGap + pinSize) pinY1 labelRight (rightGap + pinSize / 2.0) (pinY0 + pinSize / 2.0) pinLabelH)
              )
              unless(equal(openSide "top")
                RfpRect4V1CreateRect(cv list(layer "drawing") outerLeft innerTop outerRight outerTop)
                RfpRect4V1CreateRect(cv list(layer "drawing") outerLeft outerBottom leftGap innerBottom)
                RfpRect4V1CreateRect(cv list(layer "drawing") rightGap outerBottom outerRight innerBottom)
                pinY0 = RfpRect4V1Snap(outerBottom + max(0.0 (lineW - pinSize) / 2.0))
                pinY1 = RfpRect4V1Snap(pinY0 + pinSize)
                RfpRect4V1CreatePin(cv termLeft layer (leftGap - pinSize) pinY0 leftGap pinY1 labelLeft (leftGap - pinSize / 2.0) (pinY0 + pinSize / 2.0) pinLabelH)
                RfpRect4V1CreatePin(cv termRight layer rightGap pinY0 (rightGap + pinSize) pinY1 labelRight (rightGap + pinSize / 2.0) (pinY0 + pinSize / 2.0) pinLabelH)
              )
            )
          )
        )

        let((secInnerW secInnerH fineM9HRatio coarseSelHRatio coarseM9HRatio secLineW
              secSpacing xOffset yOffset priLineW openGap groundGap groundWidth selectLayer groundLayer legalGroundLayers debugLabels h1 h2 h3 h4
              sections rawSections rawSecBottom rawSecTop yShift role layer termPrefix labelPrefix height innerLeft innerRight innerBottom innerTop
              outerBottom outerTop outerH centerY fineM9OuterBottom fineM9InnerBottom fineM9InnerTop
              fineM9OuterTop coarseM9OuterBottom coarseM9InnerBottom coarseM9InnerTop coarseM9OuterTop
              fineCenter coarseCenter totalM9MetalH secLeft secRight secBottom secTop primaryRefLeft primaryRefRight primaryInnerLeft primaryInnerRight
              primaryInnerBottom primaryInnerTop mainLeft mainRight mainBottom mainTop groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop
              groundOuterLeft groundOuterRight groundOuterBottom groundOuterTop avssCx avssCy avssNet avssTerm avssFig
              section sectionLabelY labelLeft labelRight)
          secInnerW = RfpRect4V1ClampRound(SecInnerW 38.0 20.0 400.0)
          secInnerH = RfpRect4V1ClampRound(SecInnerH 18.0 10.0 200.0)
          fineM9HRatio = RfpRect4V1ClampValue(FineM9HRatio 2.0 1.0 8.0)
          coarseSelHRatio = RfpRect4V1ClampValue(CoarseSelHRatio 1.333333 1.0 8.0)
          coarseM9HRatio = RfpRect4V1ClampValue(CoarseM9HRatio 2.666667 1.0 8.0)
          secLineW = RfpRect4V1ClampRound(SecLineW 2.0 2.0 10.0)
          secSpacing = RfpRect4V1ClampRound(SecSpacing 2.0 0.0 50.0)
          xOffset = RfpRect4V1ClampRound(XOffset 4.0 0.0 200.0)
          yOffset = RfpRect4V1ClampRound(YOffset 0.0 0.0 200.0)
          priLineW = RfpRect4V1ClampRound(PriLineW 12.0 4.0 24.0)
          openGap = RfpRect4V1ClampRound(OpenGap 2.0 2.0 12.0)
          groundGap = RfpRect4V1ClampRound(GroundGap 24.0 12.0 24.0)
          groundWidth = RfpRect4V1ClampRound(GroundWidth 12.0 12.0 24.0)
          selectLayer = if(equal(SelectableLayer "M8") then "M8" else "AP")
          legalGroundLayers = list("M8" "M9" "AP")
          groundLayer = GroundLayer
          unless(member(groundLayer legalGroundLayers)
            groundLayer = "M9"
          )
          debugLabels = DebugLabels

          h1 = secInnerH
          h2 = RfpRect4V1Snap(secInnerH * fineM9HRatio)
          h3 = RfpRect4V1Snap(secInnerH * coarseSelHRatio)
          h4 = RfpRect4V1Snap(secInnerH * coarseM9HRatio)

          totalM9MetalH = h2 + h4 + 4.0 * secLineW + secSpacing
          fineM9OuterBottom = RfpRect4V1Snap(0.0 - totalM9MetalH / 2.0)
          fineM9InnerBottom = RfpRect4V1Snap(fineM9OuterBottom + secLineW)
          fineM9InnerTop = RfpRect4V1Snap(fineM9InnerBottom + h2)
          fineM9OuterTop = RfpRect4V1Snap(fineM9InnerTop + secLineW)
          coarseM9OuterBottom = RfpRect4V1Snap(fineM9OuterTop + secSpacing)
          coarseM9InnerBottom = RfpRect4V1Snap(coarseM9OuterBottom + secLineW)
          coarseM9InnerTop = RfpRect4V1Snap(coarseM9InnerBottom + h4)
          coarseM9OuterTop = RfpRect4V1Snap(coarseM9InnerTop + secLineW)
          fineCenter = RfpRect4V1Snap((fineM9OuterBottom + fineM9OuterTop) / 2.0)
          coarseCenter = RfpRect4V1Snap((coarseM9OuterBottom + coarseM9OuterTop) / 2.0)

          rawSections = nil
          rawSecBottom = nil
          rawSecTop = nil

          foreach(section list(
              list("FineSmall" selectLayer "FineSmall_SEL" h1 (0.0 - secInnerW / 2.0 - xOffset) (secInnerW / 2.0 + xOffset) (fineCenter - yOffset))
              list("FineLarge" "M9" "FineLarge_M9" h2 (0.0 - secInnerW / 2.0) (secInnerW / 2.0) fineCenter)
              list("CoarseSmall" selectLayer "CoarseSmall_SEL" h3 (0.0 - secInnerW / 2.0 - xOffset) (secInnerW / 2.0 + xOffset) (coarseCenter + yOffset))
              list("CoarseLarge" "M9" "CoarseLarge_M9" h4 (0.0 - secInnerW / 2.0) (secInnerW / 2.0) coarseCenter))
            role = car(section)
            layer = cadr(section)
            termPrefix = caddr(section)
            height = cadddr(section)
            innerLeft = RfpRect4V1Snap(car(cddddr(section)))
            innerRight = RfpRect4V1Snap(cadr(cddddr(section)))
            centerY = RfpRect4V1Snap(caddr(cddddr(section)))
            outerH = RfpRect4V1Snap(height + 2.0 * secLineW)
            outerBottom = RfpRect4V1Snap(centerY - outerH / 2.0)
            innerBottom = RfpRect4V1Snap(outerBottom + secLineW)
            innerTop = RfpRect4V1Snap(innerBottom + height)
            outerTop = RfpRect4V1Snap(innerTop + secLineW)
            rawSections = append(rawSections list(list(role layer termPrefix innerLeft innerBottom innerRight innerTop outerBottom outerTop)))
            if(rawSecBottom then
              rawSecBottom = min(rawSecBottom outerBottom)
            else
              rawSecBottom = outerBottom
            )
            if(rawSecTop then
              rawSecTop = max(rawSecTop outerTop)
            else
              rawSecTop = outerTop
            )
          )

          yShift = RfpRect4V1Snap(0.0 - (rawSecBottom + rawSecTop) / 2.0)
          sections = nil
          secBottom = nil
          secTop = nil
          secLeft = nil
          secRight = nil

          foreach(section rawSections
            role = car(section)
            layer = cadr(section)
            termPrefix = caddr(section)
            innerLeft = cadddr(section)
            innerBottom = RfpRect4V1Snap(car(cddddr(section)) + yShift)
            innerRight = cadr(cddddr(section))
            innerTop = RfpRect4V1Snap(caddr(cddddr(section)) + yShift)
            outerBottom = RfpRect4V1Snap(cadddr(cddddr(section)) + yShift)
            outerTop = RfpRect4V1Snap(car(cddddr(cddddr(section))) + yShift)
            sections = append(sections list(list(role layer termPrefix innerLeft innerBottom innerRight innerTop outerBottom outerTop)))
            if(secLeft then
              secLeft = min(secLeft innerLeft - secLineW)
            else
              secLeft = innerLeft - secLineW
            )
            if(secRight then
              secRight = max(secRight innerRight + secLineW)
            else
              secRight = innerRight + secLineW
            )
            if(secBottom then
              secBottom = min(secBottom outerBottom)
            else
              secBottom = outerBottom
            )
            if(secTop then
              secTop = max(secTop outerTop)
            else
              secTop = outerTop
            )
          )

          foreach(section sections
            role = car(section)
            layer = cadr(section)
            termPrefix = caddr(section)
            innerLeft = cadddr(section)
            innerBottom = car(cddddr(section))
            innerRight = cadr(cddddr(section))
            innerTop = caddr(cddddr(section))
            labelPrefix = strcat(termPrefix "_" layer)
            labelLeft = strcat(labelPrefix "_P1")
            labelRight = strcat(labelPrefix "_P2")
            RfpRect4V1CreateOpenLoop(pcCellView layer innerLeft innerBottom innerRight innerTop secLineW openGap "top"
              strcat(termPrefix "_P1") strcat(termPrefix "_P2") labelLeft labelRight)
            when(debugLabels
              sectionLabelY = (innerBottom + innerTop) / 2.0
              RfpRect4V1CreateLabel(pcCellView layer role 0.0 sectionLabelY max(0.5 secLineW / 2.0))
              RfpRect4V1CreateLabel(pcCellView layer strcat(role "_IBBOX") innerLeft sectionLabelY max(0.4 secLineW / 2.5))
            )
          )

          primaryRefLeft = RfpRect4V1Snap(0.0 - secInnerW / 2.0 - secLineW)
          primaryRefRight = RfpRect4V1Snap(secInnerW / 2.0 + secLineW)
          primaryInnerLeft = RfpRect4V1Snap(primaryRefLeft - 2.0)
          primaryInnerRight = RfpRect4V1Snap(primaryRefRight + 2.0)
          primaryInnerBottom = RfpRect4V1Snap(secBottom - 2.0)
          primaryInnerTop = RfpRect4V1Snap(secTop + 2.0)
          RfpRect4V1CreateOpenLoop(pcCellView "M9" primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop priLineW openGap "bottom"
            "Outer_P1" "Outer_P2" "Outer_P1_M9" "Outer_P2_M9")
          mainLeft = min(secLeft primaryInnerLeft - priLineW)
          mainRight = max(secRight primaryInnerRight + priLineW)
          mainBottom = min(secBottom primaryInnerBottom - priLineW)
          mainTop = max(secTop primaryInnerTop + priLineW)
          groundInnerLeft = RfpRect4V1Snap(mainLeft - groundGap)
          groundInnerRight = RfpRect4V1Snap(mainRight + groundGap)
          groundInnerBottom = RfpRect4V1Snap(mainBottom - groundGap)
          groundInnerTop = RfpRect4V1Snap(mainTop + groundGap)
          groundOuterLeft = RfpRect4V1Snap(groundInnerLeft - groundWidth)
          groundOuterRight = RfpRect4V1Snap(groundInnerRight + groundWidth)
          groundOuterBottom = RfpRect4V1Snap(groundInnerBottom - groundWidth)
          groundOuterTop = RfpRect4V1Snap(groundInnerTop + groundWidth)
          RfpRect4V1CreateRect(pcCellView list(groundLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop)
          RfpRect4V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop)
          RfpRect4V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom)
          RfpRect4V1CreateRect(pcCellView list(groundLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop)
          avssCx = RfpRect4V1Snap((groundInnerLeft + groundInnerRight) / 2.0)
          avssCy = RfpRect4V1Snap((groundOuterBottom + groundInnerBottom) / 2.0)
          avssNet = dbCreateNet(pcCellView "AVSS")
          avssTerm = dbCreateTerm(avssNet "AVSS" "inputOutput")
          avssFig = RfpRect4V1CreateRect(pcCellView list(groundLayer "pin") (avssCx - 1.0) (avssCy - 1.0) (avssCx + 1.0) (avssCy + 1.0))
          dbCreatePin(avssNet avssFig "AVSS")
          when(debugLabels
            RfpRect4V1CreateLabel(pcCellView "M9" "Primary_M9" 0.0 primaryInnerTop max(0.8 priLineW / 4.0))
            RfpRect4V1CreateLabel(pcCellView "M9" "SecondaryBBox" secRight secTop max(0.5 secLineW / 2.0))
            RfpRect4V1CreateLabel(pcCellView groundLayer "AVSS_GroundRing" 0.0 groundOuterBottom max(0.5 groundWidth / 4.0))
          )
        )
      )
    )
    RfpRect4V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
