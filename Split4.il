; SPDX-License-Identifier: MIT
; Four-secondary tapered transformer with M8 and AP sections and a ground ring.
; Call rfpInstallSplitXfmr4Stacked("YourScratchLib") to create RFP_SplitXfmr4Stacked_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpSplit4V1Callback()
  "{let((grid ratioGrid)
      grid = 200.0
      ratioGrid = 20.0

      cdfgData->InnerW->value = max(20.0 min(400.0 cdfgData->InnerW->value))
      cdfgData->InnerH->value = max(10.0 min(200.0 cdfgData->InnerH->value))
      cdfgData->TaperRatio->value = max(0.5 min(1.5 cdfgData->TaperRatio->value))
      cdfgData->InnerPinGap->value = max(2.0 min(12.0 cdfgData->InnerPinGap->value))
      cdfgData->InnerCoilGap->value = max(2.0 min(10.0 cdfgData->InnerCoilGap->value))
      cdfgData->OuterInnerGap->value = max(2.0 min(10.0 cdfgData->OuterInnerGap->value))
      cdfgData->OuterLineW->value = max(2.0 min(36.0 cdfgData->OuterLineW->value))
      cdfgData->OuterPinGap->value = max(2.0 min(12.0 cdfgData->OuterPinGap->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))
      cdfgData->M8LineW->value = max(1.0 min(10.0 cdfgData->M8LineW->value))
      cdfgData->M8XOffset->value = max(2.0 min(10.0 cdfgData->M8XOffset->value))
      cdfgData->APLineW->value = max(2.0 min(10.0 cdfgData->APLineW->value))
      cdfgData->APXOffset->value = max(-2.0 min(16.0 cdfgData->APXOffset->value))

      cdfgData->InnerW->value = pcRound(cdfgData->InnerW->value * grid) / grid
      cdfgData->InnerH->value = pcRound(cdfgData->InnerH->value * grid) / grid
      cdfgData->TaperRatio->value = pcRound(cdfgData->TaperRatio->value * ratioGrid) / ratioGrid
      cdfgData->InnerPinGap->value = pcRound(cdfgData->InnerPinGap->value * grid) / grid
      cdfgData->InnerCoilGap->value = pcRound(cdfgData->InnerCoilGap->value * grid) / grid
      cdfgData->OuterInnerGap->value = pcRound(cdfgData->OuterInnerGap->value * grid) / grid
      cdfgData->OuterLineW->value = pcRound(cdfgData->OuterLineW->value * grid) / grid
      cdfgData->OuterPinGap->value = pcRound(cdfgData->OuterPinGap->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
      cdfgData->M8LineW->value = pcRound(cdfgData->M8LineW->value * grid) / grid
      cdfgData->M8XOffset->value = pcRound(cdfgData->M8XOffset->value * grid) / grid
      cdfgData->APLineW->value = pcRound(cdfgData->APLineW->value * grid) / grid
      cdfgData->APXOffset->value = pcRound(cdfgData->APXOffset->value * grid) / grid
    }"
)

procedure(RfpSplit4V1CreateCdf(libName cellName)
  let((cell cdf cb old p)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("InnerW" "InnerH" "TaperRatio" "InnerLineW" "InnerPinGap" "InnerCoilGap"
                           "OuterInnerGap" "OuterLineW" "OuterPinGap" "OuterLayer"
                           "Inner1Layer" "Inner2Layer" "Inner3Layer" "Inner4Layer"
                           "GroundGap" "GroundWidth" "GroundLayer" "M8LineW" "M8XOffset"
                           "APLineW" "APXOffset")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpSplit4V1Callback()

    p = cdfCreateParam(cdf ?name "InnerW" ?prompt "InnerW" ?type "float" ?defValue 38.0 ?callback cb)
    p~>minValue = 20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "InnerH" ?prompt "InnerH" ?type "float" ?defValue 18.0 ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "TaperRatio" ?prompt "TaperRatio" ?type "float" ?defValue 1.0 ?callback cb)
    p~>minValue = 0.5
    p~>maxValue = 1.5
    p = cdfCreateParam(cdf ?name "InnerPinGap" ?prompt "InnerPinGap" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "InnerCoilGap" ?prompt "InnerCoilGap" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "OuterInnerGap" ?prompt "OuterInnerGap" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "OuterLineW" ?prompt "OuterLineW" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 36.0
    p = cdfCreateParam(cdf ?name "OuterPinGap" ?prompt "OuterPinGap" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 12.0
    p = cdfCreateParam(cdf ?name "GroundGap" ?prompt "GroundGap" ?type "float" ?defValue 24.0 ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundWidth" ?prompt "GroundWidth" ?type "float" ?defValue 12.0 ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "M8LineW" ?prompt "M8LineW" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "M8XOffset" ?prompt "M8XOffset" ?type "float" ?defValue 4.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "APLineW" ?prompt "APLineW" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 10.0
    p = cdfCreateParam(cdf ?name "APXOffset" ?prompt "APXOffset" ?type "float" ?defValue -2.0 ?callback cb)
    p~>minValue = -2.0
    p~>maxValue = 16.0
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallSplitXfmr4Stacked(libName)
  RfpSplit4V1Install(libName "RFP_SplitXfmr4Stacked_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallSplit4(libName)
  RfpSplit4V1Install(libName "RFP_Split4_v1")
)

procedure(RfpSplit4V1Install(libName cellName)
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
        (InnerW float 38.0)
        (InnerH float 18.0)
        (TaperRatio float 1.0)
        (InnerPinGap float 2.0)
        (InnerCoilGap float 2.0)
        (OuterInnerGap float 2.0)
        (OuterLineW float 2.0)
        (OuterPinGap float 2.0)
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (M8LineW float 2.0)
        (M8XOffset float 4.0)
        (APLineW float 2.0)
        (APXOffset float -2.0)
      )
      let((pinSize grid ratioGrid innerW innerH taperRatio innerLineW innerPinGap innerCoilGap
            outerInnerGap outerLineW outerPinGap groundGap groundWidth m8LineW m8XOffset
            apLineW apXOffset
            h1 h2 h3 h4 pH1 pH2 pH3 pH4 innerPhysW outerPhysW outerPhysH innerX innerY
            x0 y0 w h center leftGap rightGap pinY0 pinY1 net fig idx heights y term1 term2
            gInnerLeft gInnerRight gInnerBottom gInnerTop gOuterLeft gOuterRight gOuterBottom gOuterTop
            avssCx avssCy avssNet avssFig
            m8LeftOuter m8LeftInner m8RightInner m8RightOuter m8Bottom m8Top m8VertBottom m8BotTop m8TopBottom
            m8Term1 m8Term2 m8Net m8Fig m8PinY0 m8PinY1
            apLeftOuter apLeftInner apRightInner apRightOuter apBottom apTop apTopBottom apTerm1 apTerm2
            apNet apFig apPinY0 apPinY1)
        pinSize = 2.0
        grid = 200.0
        ratioGrid = 20.0
        innerLineW = 2.0

        innerW = InnerW
        unless(numberp(innerW) innerW = 38.0)
        innerW = pcRound(max(20.0 min(400.0 innerW)) * grid) / grid
        innerH = InnerH
        unless(numberp(innerH) innerH = 18.0)
        innerH = pcRound(max(10.0 min(200.0 innerH)) * grid) / grid
        taperRatio = TaperRatio
        unless(numberp(taperRatio) taperRatio = 1.0)
        taperRatio = pcRound(max(0.5 min(1.5 taperRatio)) * ratioGrid) / ratioGrid
        innerPinGap = InnerPinGap
        unless(numberp(innerPinGap) innerPinGap = 2.0)
        innerPinGap = pcRound(max(2.0 min(12.0 innerPinGap)) * grid) / grid
        innerCoilGap = InnerCoilGap
        unless(numberp(innerCoilGap) innerCoilGap = 2.0)
        innerCoilGap = pcRound(max(2.0 min(10.0 innerCoilGap)) * grid) / grid
        outerInnerGap = OuterInnerGap
        unless(numberp(outerInnerGap) outerInnerGap = 2.0)
        outerInnerGap = pcRound(max(2.0 min(10.0 outerInnerGap)) * grid) / grid
        outerLineW = OuterLineW
        unless(numberp(outerLineW) outerLineW = 2.0)
        outerLineW = pcRound(max(2.0 min(36.0 outerLineW)) * grid) / grid
        outerPinGap = OuterPinGap
        unless(numberp(outerPinGap) outerPinGap = 2.0)
        outerPinGap = pcRound(max(2.0 min(12.0 outerPinGap)) * grid) / grid
        groundGap = GroundGap
        unless(numberp(groundGap) groundGap = 24.0)
        groundGap = pcRound(max(12.0 min(24.0 groundGap)) * grid) / grid
        groundWidth = GroundWidth
        unless(numberp(groundWidth) groundWidth = 12.0)
        groundWidth = pcRound(max(12.0 min(24.0 groundWidth)) * grid) / grid
        m8LineW = M8LineW
        unless(numberp(m8LineW) m8LineW = 2.0)
        m8LineW = pcRound(max(1.0 min(10.0 m8LineW)) * grid) / grid
        m8XOffset = M8XOffset
        unless(numberp(m8XOffset) m8XOffset = 4.0)
        m8XOffset = pcRound(max(2.0 min(10.0 m8XOffset)) * grid) / grid
        apLineW = APLineW
        unless(numberp(apLineW) apLineW = 2.0)
        apLineW = pcRound(max(2.0 min(10.0 apLineW)) * grid) / grid
        apXOffset = APXOffset
        unless(numberp(apXOffset) apXOffset = -2.0)
        apXOffset = pcRound(max(-2.0 min(16.0 apXOffset)) * grid) / grid

        h1 = pcRound(innerH * grid) / grid
        h2 = pcRound(innerH * taperRatio * grid) / grid
        h3 = pcRound(innerH * taperRatio * taperRatio * grid) / grid
        h4 = pcRound(innerH * taperRatio * taperRatio * taperRatio * grid) / grid
        pH1 = h1 + innerLineW
        pH2 = h2 + innerLineW
        pH3 = h3 + innerLineW
        pH4 = h4 + innerLineW
        innerPhysW = innerW + innerLineW
        outerPhysW = innerPhysW + 2.0 * outerInnerGap + 2.0 * outerLineW
        outerPhysH = pH1 + pH2 + pH3 + pH4 + 3.0 * innerCoilGap + 2.0 * outerInnerGap + 2.0 * outerLineW
        innerX = outerLineW + outerInnerGap
        innerY = outerLineW + outerInnerGap

        gInnerLeft = 0.0 - groundGap
        gInnerBottom = 0.0 - groundGap
        gInnerRight = outerPhysW + groundGap
        gInnerTop = outerPhysH + groundGap
        gOuterLeft = gInnerLeft - groundWidth
        gOuterBottom = gInnerBottom - groundWidth
        gOuterRight = gInnerRight + groundWidth
        gOuterTop = gInnerTop + groundWidth

        dbCreateRect(pcCellView list("M9" "drawing") list(list(gOuterLeft gOuterBottom) list(gInnerLeft gOuterTop)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(gInnerRight gOuterBottom) list(gOuterRight gOuterTop)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(gInnerLeft gOuterBottom) list(gInnerRight gInnerBottom)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(gInnerLeft gInnerTop) list(gInnerRight gOuterTop)))

        avssCx = outerPhysW / 2.0
        avssCy = (gOuterBottom + gInnerBottom) / 2.0
        avssNet = dbCreateNet(pcCellView "AVSS")
        dbCreateTerm(avssNet "AVSS" "inputOutput")
        avssFig = dbCreateRect(pcCellView list("M9" "pin")
          list(list(avssCx - 1.0 avssCy - 1.0) list(avssCx + 1.0 avssCy + 1.0)))
        dbCreatePin(avssNet avssFig "AVSS")

        outerPinGap = min(outerPinGap outerPhysW - 2.0 * pinSize)
        center = outerPhysW / 2.0
        leftGap = center - outerPinGap / 2.0
        rightGap = center + outerPinGap / 2.0
        pinY0 = max(0.0 (outerLineW - pinSize) / 2.0)
        pinY1 = pinY0 + pinSize
        dbCreateRect(pcCellView list("M9" "drawing") list(list(0.0 0.0) list(outerLineW outerPhysH)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(outerPhysW - outerLineW 0.0) list(outerPhysW outerPhysH)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(0.0 outerPhysH - outerLineW) list(outerPhysW outerPhysH)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(0.0 0.0) list(leftGap outerLineW)))
        dbCreateRect(pcCellView list("M9" "drawing") list(list(rightGap 0.0) list(outerPhysW outerLineW)))
        net = dbCreateNet(pcCellView "Outer_P1")
        dbCreateTerm(net "Outer_P1" "inputOutput")
        fig = dbCreateRect(pcCellView list("M9" "pin") list(list(leftGap - pinSize pinY0) list(leftGap pinY1)))
        dbCreatePin(net fig "Outer_P1")
        net = dbCreateNet(pcCellView "Outer_P2")
        dbCreateTerm(net "Outer_P2" "inputOutput")
        fig = dbCreateRect(pcCellView list("M9" "pin") list(list(rightGap pinY0) list(rightGap + pinSize pinY1)))
        dbCreatePin(net fig "Outer_P2")

        heights = list(pH1 pH2 pH3 pH4)
        y = innerY
        idx = 1
        foreach(h heights
          x0 = innerX
          y0 = y
          w = innerPhysW
          innerPinGap = min(innerPinGap w - 2.0 * pinSize)
          center = x0 + w / 2.0
          leftGap = center - innerPinGap / 2.0
          rightGap = center + innerPinGap / 2.0
          pinY0 = y0 + max(0.0 (innerLineW - pinSize) / 2.0)
          pinY1 = pinY0 + pinSize
          dbCreateRect(pcCellView list("M9" "drawing") list(list(x0 y0) list(x0 + innerLineW y0 + h)))
          dbCreateRect(pcCellView list("M9" "drawing") list(list(x0 + w - innerLineW y0) list(x0 + w y0 + h)))
          dbCreateRect(pcCellView list("M9" "drawing") list(list(x0 y0 + h - innerLineW) list(x0 + w y0 + h)))
          dbCreateRect(pcCellView list("M9" "drawing") list(list(x0 y0) list(leftGap y0 + innerLineW)))
          dbCreateRect(pcCellView list("M9" "drawing") list(list(rightGap y0) list(x0 + w y0 + innerLineW)))
          term1 = sprintf(nil "Inner_P%d" (idx * 2 - 1))
          term2 = sprintf(nil "Inner_P%d" (idx * 2))
          net = dbCreateNet(pcCellView term1)
          dbCreateTerm(net term1 "inputOutput")
          fig = dbCreateRect(pcCellView list("M9" "pin") list(list(leftGap - pinSize pinY0) list(leftGap pinY1)))
          dbCreatePin(net fig term1)
          net = dbCreateNet(pcCellView term2)
          dbCreateTerm(net term2 "inputOutput")
          fig = dbCreateRect(pcCellView list("M9" "pin") list(list(rightGap pinY0) list(rightGap + pinSize pinY1)))
          dbCreatePin(net fig term2)

          m8LeftOuter = x0 - m8XOffset
          m8LeftInner = m8LeftOuter + m8LineW
          m8RightOuter = x0 + w + m8XOffset
          m8RightInner = m8RightOuter - m8LineW
          m8Bottom = y0 - 6.0
          m8Top = y0 + h - 6.0
          m8BotTop = m8Bottom + m8LineW
          m8TopBottom = m8Top - m8LineW
          if(idx == 1 then
            m8VertBottom = m8BotTop
          else
            m8VertBottom = m8Bottom
          )
          dbCreateRect(pcCellView list("M8" "drawing") list(list(m8LeftOuter m8VertBottom) list(m8LeftInner m8Top)))
          dbCreateRect(pcCellView list("M8" "drawing") list(list(m8RightInner m8VertBottom) list(m8RightOuter m8Top)))
          dbCreateRect(pcCellView list("M8" "drawing") list(list(m8LeftOuter m8Bottom) list(m8RightOuter m8BotTop)))
          dbCreateRect(pcCellView list("M8" "drawing") list(list(rightGap m8TopBottom) list(m8RightOuter m8Top)))
          dbCreateRect(pcCellView list("M8" "drawing") list(list(m8LeftOuter m8TopBottom) list(leftGap m8Top)))
          m8Term1 = sprintf(nil "Inner_P%d_M8" (idx * 2 - 1))
          m8Term2 = sprintf(nil "Inner_P%d_M8" (idx * 2))
          m8PinY0 = m8Top - m8LineW
          m8PinY1 = m8Top
          m8Net = dbCreateNet(pcCellView m8Term1)
          dbCreateTerm(m8Net m8Term1 "inputOutput")
          m8Fig = dbCreateRect(pcCellView list("M8" "pin") list(list(leftGap - m8LineW m8PinY0) list(leftGap m8PinY1)))
          dbCreatePin(m8Net m8Fig m8Term1)
          m8Net = dbCreateNet(pcCellView m8Term2)
          dbCreateTerm(m8Net m8Term2 "inputOutput")
          m8Fig = dbCreateRect(pcCellView list("M8" "pin") list(list(rightGap m8PinY0) list(rightGap + m8LineW m8PinY1)))
          dbCreatePin(m8Net m8Fig m8Term2)

          apLeftOuter = x0 - apXOffset
          apLeftInner = apLeftOuter + apLineW
          apRightOuter = x0 + w + apXOffset
          apRightInner = apRightOuter - apLineW
          apBottom = y0 - apLineW
          apTop = apBottom + h - innerLineW
          apTopBottom = apTop - apLineW
          dbCreateRect(pcCellView list("AP" "drawing") list(list(apLeftOuter apBottom) list(apLeftInner apTop)))
          dbCreateRect(pcCellView list("AP" "drawing") list(list(apRightInner apBottom) list(apRightOuter apTop)))
          dbCreateRect(pcCellView list("AP" "drawing") list(list(apLeftOuter apBottom) list(apRightOuter apBottom + apLineW)))
          dbCreateRect(pcCellView list("AP" "drawing") list(list(rightGap apTopBottom) list(apRightOuter apTop)))
          dbCreateRect(pcCellView list("AP" "drawing") list(list(apLeftOuter apTopBottom) list(leftGap apTop)))
          apTerm1 = sprintf(nil "Inner_P%d_AP" (9 - idx * 2))
          apTerm2 = sprintf(nil "Inner_P%d_AP" (10 - idx * 2))
          apPinY0 = apTop - apLineW
          apPinY1 = apTop
          apNet = dbCreateNet(pcCellView apTerm1)
          dbCreateTerm(apNet apTerm1 "inputOutput")
          apFig = dbCreateRect(pcCellView list("AP" "pin") list(list(leftGap - apLineW apPinY0) list(leftGap apPinY1)))
          dbCreatePin(apNet apFig apTerm1)
          apNet = dbCreateNet(pcCellView apTerm2)
          dbCreateTerm(apNet apTerm2 "inputOutput")
          apFig = dbCreateRect(pcCellView list("AP" "pin") list(list(rightGap apPinY0) list(rightGap + apLineW apPinY1)))
          dbCreatePin(apNet apFig apTerm2)

          y = y + h + innerCoilGap
          idx = idx + 1
        )
      )
    )
    RfpSplit4V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
