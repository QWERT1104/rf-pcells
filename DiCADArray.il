; SPDX-License-Identifier: MIT
; Differential capacitor with a selectable number of switch bars per side and a ground ring.
; rfpInstallDiCADArray("YourScratchLib") creates RFP_DiCADArray_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; No via definitions required.

procedure(RfpDiCADArrayV1Callback()
  "{let((grid)
      grid = 200.0
      cdfgData->body_lineW->value = max(2.0 min(12.0 cdfgData->body_lineW->value))
      cdfgData->body_gap->value = max(1.0 min(12.0 cdfgData->body_gap->value))
      cdfgData->m8_bar_gap_x->value = max(1.0 min(24.0 cdfgData->m8_bar_gap_x->value))
      cdfgData->top_extension->value = max(2.0 min(40.0 cdfgData->top_extension->value))
      cdfgData->n_sw->value = max(1 min(400 fix(cdfgData->n_sw->value)))
      cdfgData->m8_bar_len_x->value = max(2.0 min(100.0 cdfgData->m8_bar_len_x->value))
      cdfgData->m8_bar_h_y->value = max(0.4 min(12.0 cdfgData->m8_bar_h_y->value))
      cdfgData->m8_bar_gap_y->value = max(0.4 min(12.0 cdfgData->m8_bar_gap_y->value))
      cdfgData->ground_gap->value = max(12.0 min(24.0 cdfgData->ground_gap->value))
      cdfgData->ground_width->value = max(12.0 min(24.0 cdfgData->ground_width->value))

      cdfgData->body_lineW->value = pcRound(cdfgData->body_lineW->value * grid) / grid
      cdfgData->body_gap->value = pcRound(cdfgData->body_gap->value * grid) / grid
      cdfgData->m8_bar_gap_x->value = pcRound(cdfgData->m8_bar_gap_x->value * grid) / grid
      cdfgData->top_extension->value = pcRound(cdfgData->top_extension->value * grid) / grid
      cdfgData->m8_bar_len_x->value = pcRound(cdfgData->m8_bar_len_x->value * grid) / grid
      cdfgData->m8_bar_h_y->value = pcRound(cdfgData->m8_bar_h_y->value * grid) / grid
      cdfgData->m8_bar_gap_y->value = pcRound(cdfgData->m8_bar_gap_y->value * grid) / grid
      cdfgData->ground_gap->value = pcRound(cdfgData->ground_gap->value * grid) / grid
      cdfgData->ground_width->value = pcRound(cdfgData->ground_width->value * grid) / grid
    }"
)

procedure(RfpDiCADArrayV1CreateCdf(libName cellName)
  let((cell cdf cb old p layerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("body_layer" "body_lineW" "body_gap" "top_extension"
                           "n_sw" "m8_bar_gap_x" "m8_bar_len_x" "m8_bar_h_y" "m8_bar_gap_y"
                           "ground_gap" "ground_width")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpDiCADArrayV1Callback()
    layerChoices = list("M9" "AP")

    cdfCreateParam(cdf ?name "body_layer" ?prompt "Body And Ground Metal Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    p = cdfCreateParam(cdf ?name "body_lineW" ?prompt "Body Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "body_gap" ?prompt "Body Inner Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "m8_bar_gap_x" ?prompt "M8 Bar Horizontal Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "top_extension" ?prompt "Body Top Extension" ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 40.0
    p = cdfCreateParam(cdf ?name "n_sw" ?prompt "M8 Bars Per Side" ?type "int" ?defValue 11 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 400
    p = cdfCreateParam(cdf ?name "m8_bar_len_x" ?prompt "M8 Bar Length From M8 Inner Edge" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 100.0
    p = cdfCreateParam(cdf ?name "m8_bar_h_y" ?prompt "M8 Bar Height" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "m8_bar_gap_y" ?prompt "M8 Bar Edge Gap" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "ground_gap" ?prompt "AVSS Ring Gap From Body Boundary" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "ground_width" ?prompt "AVSS Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallDiCADArray(libName)
  let((lib cellName)
    cellName = "RFP_DiCADArray_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (body_layer string "M9")
        (body_lineW float 2.0)
        (body_gap float 2.0)
        (m8_bar_gap_x float 2.0)
        (top_extension float 4.0)
        (n_sw int 11)
        (m8_bar_len_x float 6.0)
        (m8_bar_h_y float 0.4)
        (m8_bar_gap_y float 0.4)
        (ground_gap float 24.0)
        (ground_width float 12.0)
      )
      prog(()
        unless(isCallable('RfpDiCADArrayV1Snap)
          procedure(RfpDiCADArrayV1Snap(value)
            pcRound(value * 200.0) / 200.0
          )
        )

        unless(isCallable('RfpDiCADArrayV1ClampRound)
          procedure(RfpDiCADArrayV1ClampRound(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpDiCADArrayV1Snap(max(minVal min(maxVal v)))
            )
          )
        )

        unless(isCallable('RfpDiCADArrayV1ClampInt)
          procedure(RfpDiCADArrayV1ClampInt(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              max(minVal min(maxVal fix(v)))
            )
          )
        )

        unless(isCallable('RfpDiCADArrayV1CreateRect)
          procedure(RfpDiCADArrayV1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpDiCADArrayV1Snap(min(x0 x1)) RfpDiCADArrayV1Snap(min(y0 y1)))
                   list(RfpDiCADArrayV1Snap(max(x0 x1)) RfpDiCADArrayV1Snap(max(y0 y1)))))
          )
        )

        unless(isCallable('RfpDiCADArrayV1GetOrCreateNet)
          procedure(RfpDiCADArrayV1GetOrCreateNet(cv netName)
            let((net)
              net = nil
              foreach(existingNet cv~>nets
                when(equal(existingNet~>name netName)
                  net = existingNet
                )
              )
              unless(net
                net = dbCreateNet(cv netName)
              )
              net
            )
          )
        )

        unless(isCallable('RfpDiCADArrayV1CreateNetRect)
          procedure(RfpDiCADArrayV1CreateNetRect(cv lpp x0 y0 x1 y1 netName)
            let((fig net)
              fig = RfpDiCADArrayV1CreateRect(cv lpp x0 y0 x1 y1)
              when(netName
                net = RfpDiCADArrayV1GetOrCreateNet(cv netName)
                when(fig && net
                  errset(fig~>net = net t)
                )
              )
              fig
            )
          )
        )

        unless(isCallable('RfpDiCADArrayV1CreatePin)
          procedure(RfpDiCADArrayV1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig pinObj)
              net = RfpDiCADArrayV1GetOrCreateNet(cv termName)
              unless(net
                error("Could not create/find net %s\n" termName)
              )
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpDiCADArrayV1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              pinObj = dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              list(net term fig pinObj)
            )
          )
        )

        unless(isCallable('RfpDiCADArrayV1SwName)
          procedure(RfpDiCADArrayV1SwName(prefix idx)
            sprintf(nil "%s<%d>" prefix idx)
          )
        )

        let((bodyLayer bodyLineW bodyGap m8GapX topExt nSw barLen barH barGap groundGap groundW activeH bodyH
              gapHalf m8GapHalf pBodyLeft pBodyRight nBodyLeft nBodyRight pCenter nCenter bodyPinSize
              bodyPinY0 bodyPinY1 m8PinW m8PinH i barTop barBot pinCY swName
              mainLeft mainRight mainBottom mainTop groundInnerLeft groundInnerRight groundInnerBottom groundInnerTop
              groundOuterLeft groundOuterRight groundOuterBottom groundOuterTop avssY0 avssY1)
          bodyLayer = if(equal(body_layer "AP") then "AP" else "M9")
          bodyLineW = RfpDiCADArrayV1ClampRound(body_lineW 2.0 2.0 12.0)
          bodyGap = RfpDiCADArrayV1ClampRound(body_gap 2.0 1.0 12.0)
          m8GapX = RfpDiCADArrayV1ClampRound(m8_bar_gap_x 2.0 1.0 24.0)
          topExt = RfpDiCADArrayV1ClampRound(top_extension 4.0 2.0 40.0)
          nSw = RfpDiCADArrayV1ClampInt(n_sw 11 1 400)
          barLen = RfpDiCADArrayV1ClampRound(m8_bar_len_x 6.0 2.0 100.0)
          barH = RfpDiCADArrayV1ClampRound(m8_bar_h_y 0.4 0.4 12.0)
          barGap = RfpDiCADArrayV1ClampRound(m8_bar_gap_y 0.4 0.4 12.0)
          groundGap = RfpDiCADArrayV1ClampRound(ground_gap 24.0 12.0 24.0)
          groundW = RfpDiCADArrayV1ClampRound(ground_width 12.0 12.0 24.0)




          activeH = RfpDiCADArrayV1Snap(nSw * barH + (nSw - 1) * barGap)
          bodyH = RfpDiCADArrayV1Snap(topExt + activeH)
          gapHalf = bodyGap / 2.0
          m8GapHalf = m8GapX / 2.0
          bodyPinSize = 2.0
          m8PinW = 0.4
          m8PinH = 0.4

          pBodyLeft = RfpDiCADArrayV1Snap(0.0 - gapHalf - bodyLineW)
          pBodyRight = RfpDiCADArrayV1Snap(0.0 - gapHalf)
          nBodyLeft = RfpDiCADArrayV1Snap(gapHalf)
          nBodyRight = RfpDiCADArrayV1Snap(gapHalf + bodyLineW)

          RfpDiCADArrayV1CreateNetRect(pcCellView list(bodyLayer "drawing") pBodyLeft 0.0 pBodyRight bodyH "P")
          RfpDiCADArrayV1CreateNetRect(pcCellView list(bodyLayer "drawing") nBodyLeft 0.0 nBodyRight bodyH "N")

          pCenter = (pBodyLeft + pBodyRight) / 2.0
          nCenter = (nBodyLeft + nBodyRight) / 2.0
          bodyPinY0 = RfpDiCADArrayV1Snap(bodyH - bodyPinSize)
          bodyPinY1 = bodyH
          RfpDiCADArrayV1CreatePin(pcCellView "P" bodyLayer (pCenter - bodyPinSize / 2.0) bodyPinY0 (pCenter + bodyPinSize / 2.0) bodyPinY1)
          RfpDiCADArrayV1CreatePin(pcCellView "N" bodyLayer (nCenter - bodyPinSize / 2.0) bodyPinY0 (nCenter + bodyPinSize / 2.0) bodyPinY1)

          for(i 0 (nSw - 1)
            barTop = RfpDiCADArrayV1Snap(bodyH - topExt - i * (barH + barGap))
            barBot = RfpDiCADArrayV1Snap(barTop - barH)
            pinCY = (barTop + barBot) / 2.0

            swName = RfpDiCADArrayV1SwName("SW_P" i)
            RfpDiCADArrayV1CreateNetRect(pcCellView list("M8" "drawing") (0.0 - m8GapHalf - barLen) barBot (0.0 - m8GapHalf) barTop swName)
            RfpDiCADArrayV1CreateNetRect(pcCellView list("M8" "drawing") (0.0 - m8GapHalf - m8PinW) (pinCY - m8PinH / 2.0) (0.0 - m8GapHalf) (pinCY + m8PinH / 2.0) swName)
            RfpDiCADArrayV1CreatePin(pcCellView swName "M8" (0.0 - m8GapHalf - m8PinW) (pinCY - m8PinH / 2.0) (0.0 - m8GapHalf) (pinCY + m8PinH / 2.0))

            swName = RfpDiCADArrayV1SwName("SW_N" i)
            RfpDiCADArrayV1CreateNetRect(pcCellView list("M8" "drawing") m8GapHalf barBot (m8GapHalf + barLen) barTop swName)
            RfpDiCADArrayV1CreateNetRect(pcCellView list("M8" "drawing") m8GapHalf (pinCY - m8PinH / 2.0) (m8GapHalf + m8PinW) (pinCY + m8PinH / 2.0) swName)
            RfpDiCADArrayV1CreatePin(pcCellView swName "M8" m8GapHalf (pinCY - m8PinH / 2.0) (m8GapHalf + m8PinW) (pinCY + m8PinH / 2.0))
          )


          mainLeft = pBodyLeft
          mainRight = nBodyRight
          mainBottom = 0.0
          mainTop = bodyH
          groundInnerLeft = RfpDiCADArrayV1Snap(mainLeft - groundGap)
          groundInnerRight = RfpDiCADArrayV1Snap(mainRight + groundGap)
          groundInnerBottom = RfpDiCADArrayV1Snap(mainBottom - groundGap)
          groundInnerTop = RfpDiCADArrayV1Snap(mainTop + groundGap)
          groundOuterLeft = RfpDiCADArrayV1Snap(groundInnerLeft - groundW)
          groundOuterRight = RfpDiCADArrayV1Snap(groundInnerRight + groundW)
          groundOuterBottom = RfpDiCADArrayV1Snap(groundInnerBottom - groundW)
          groundOuterTop = RfpDiCADArrayV1Snap(groundInnerTop + groundW)

          RfpDiCADArrayV1CreateNetRect(pcCellView list(bodyLayer "drawing") groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop "AVSS")
          RfpDiCADArrayV1CreateNetRect(pcCellView list(bodyLayer "drawing") groundInnerRight groundOuterBottom groundOuterRight groundOuterTop "AVSS")
          RfpDiCADArrayV1CreateNetRect(pcCellView list(bodyLayer "drawing") groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom "AVSS")
          RfpDiCADArrayV1CreateNetRect(pcCellView list(bodyLayer "drawing") groundInnerLeft groundInnerTop groundInnerRight groundOuterTop "AVSS")
          avssY0 = RfpDiCADArrayV1Snap(groundOuterBottom + (groundW - 2.0) / 2.0)
          avssY1 = RfpDiCADArrayV1Snap(avssY0 + 2.0)
          RfpDiCADArrayV1CreatePin(pcCellView "AVSS" bodyLayer -1.0 avssY0 1.0 avssY1)
        )
      )
    )
    RfpDiCADArrayV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
