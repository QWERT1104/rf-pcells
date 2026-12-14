; SPDX-License-Identifier: MIT
; Four secondary windings with independent layer selection and a tapered height profile.
; rfpInstallSplitXfmr4Layered("YourScratchLib") creates RFP_SplitXfmr4Layered_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; No via definitions required.

procedure(RfpSplitXfmr4LayeredV1Callback()
  "{let((grid ratioGrid)
      grid = 200.0
      ratioGrid = 100.0

      cdfgData->InnerW->value = max(20.0 min(400.0 cdfgData->InnerW->value))
      cdfgData->InnerH->value = max(10.0 min(200.0 cdfgData->InnerH->value))
      cdfgData->TaperRatio->value = max(0.5 min(1.6 cdfgData->TaperRatio->value))
      cdfgData->InnerLineW->value = max(2.0 min(12.0 cdfgData->InnerLineW->value))
      cdfgData->InnerPinGap->value = max(2.0 min(12.0 cdfgData->InnerPinGap->value))
      cdfgData->InnerCoilGap->value = max(2.0 min(10.0 cdfgData->InnerCoilGap->value))
      cdfgData->OuterInnerGap->value = max(2.0 min(10.0 cdfgData->OuterInnerGap->value))
      cdfgData->OuterLineW->value = max(2.0 min(36.0 cdfgData->OuterLineW->value))
      cdfgData->OuterPinGap->value = max(2.0 min(12.0 cdfgData->OuterPinGap->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))

      cdfgData->InnerW->value = pcRound(cdfgData->InnerW->value * grid) / grid
      cdfgData->InnerH->value = pcRound(cdfgData->InnerH->value * grid) / grid
      cdfgData->TaperRatio->value = pcRound(cdfgData->TaperRatio->value * ratioGrid) / ratioGrid
      cdfgData->InnerLineW->value = pcRound(cdfgData->InnerLineW->value * grid) / grid
      cdfgData->InnerPinGap->value = pcRound(cdfgData->InnerPinGap->value * grid) / grid
      cdfgData->InnerCoilGap->value = pcRound(cdfgData->InnerCoilGap->value * grid) / grid
      cdfgData->OuterInnerGap->value = pcRound(cdfgData->OuterInnerGap->value * grid) / grid
      cdfgData->OuterLineW->value = pcRound(cdfgData->OuterLineW->value * grid) / grid
      cdfgData->OuterPinGap->value = pcRound(cdfgData->OuterPinGap->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpSplitXfmr4LayeredV1CreateCdf(libName cellName)
  let((cell cdf cb old layerChoices p)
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
                           "GroundGap" "GroundWidth" "GroundLayer")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpSplitXfmr4LayeredV1Callback()
    layerChoices = list("M8" "M9" "AP")

    p = cdfCreateParam(cdf ?name "InnerW" ?prompt "InnerW" ?type "float" ?defValue 38.0 ?callback cb)
    p~>minValue = 20.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "InnerH" ?prompt "InnerH" ?type "float" ?defValue 18.0 ?callback cb)
    p~>minValue = 10.0
    p~>maxValue = 200.0
    p = cdfCreateParam(cdf ?name "TaperRatio" ?prompt "TaperRatio" ?type "float" ?defValue 1.0 ?callback cb)
    p~>minValue = 0.5
    p~>maxValue = 1.6
    p = cdfCreateParam(cdf ?name "InnerLineW" ?prompt "InnerLineW" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 12.0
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
    cdfCreateParam(cdf ?name "OuterLayer" ?prompt "OuterLayer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "Inner1Layer" ?prompt "Inner1Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "Inner2Layer" ?prompt "Inner2Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "Inner3Layer" ?prompt "Inner3Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "Inner4Layer" ?prompt "Inner4Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    p = cdfCreateParam(cdf ?name "GroundGap" ?prompt "GroundGap" ?type "float" ?defValue 24.0 ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "GroundWidth" ?prompt "GroundWidth" ?type "float" ?defValue 12.0 ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "GroundLayer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallSplitXfmr4Layered(libName)
  let((lib cellName)
    cellName = "RFP_SplitXfmr4Layered_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (InnerW float 38.0)
        (InnerH float 18.0)
        (TaperRatio float 1.0)
        (InnerLineW float 2.0)
        (InnerPinGap float 2.0)
        (InnerCoilGap float 2.0)
        (OuterInnerGap float 2.0)
        (OuterLineW float 2.0)
        (OuterPinGap float 2.0)
        (OuterLayer string "M9")
        (Inner1Layer string "M9")
        (Inner2Layer string "M9")
        (Inner3Layer string "M9")
        (Inner4Layer string "M9")
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
      )
      let((pinSize grid ratioGrid legalLayers innerW innerH taperRatio innerLineW innerPinGap innerCoilGap
            outerInnerGap outerLineW outerPinGap groundGap outerLayer inner1Layer inner2Layer inner3Layer inner4Layer groundLayer
            groundWidth
            h1 h2 h3 h4 pH1 pH2 pH3 pH4 innerPhysW outerPhysW outerPhysH innerX innerY
            x0 y0 w h layer center leftGap rightGap pinY0 pinY1 net fig idx layers heights y term1 term2
            gInnerLeft gInnerRight gInnerBottom gInnerTop gOuterLeft gOuterRight gOuterBottom gOuterTop
            avssCx avssCy avssNet avssFig)
        pinSize = 2.0
        grid = 200.0
        ratioGrid = 100.0
        legalLayers = list("M8" "M9" "AP")

        innerW = InnerW
        unless(numberp(innerW) innerW = 38.0)
        innerW = pcRound(max(20.0 min(400.0 innerW)) * grid) / grid
        innerH = InnerH
        unless(numberp(innerH) innerH = 18.0)
        innerH = pcRound(max(10.0 min(200.0 innerH)) * grid) / grid
        taperRatio = TaperRatio
        unless(numberp(taperRatio) taperRatio = 1.0)
        taperRatio = pcRound(max(0.5 min(1.6 taperRatio)) * ratioGrid) / ratioGrid
        innerLineW = InnerLineW
        unless(numberp(innerLineW) innerLineW = 2.0)
        innerLineW = pcRound(max(2.0 min(12.0 innerLineW)) * grid) / grid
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

        outerLayer = OuterLayer
        unless(member(outerLayer legalLayers) outerLayer = "M9")
        inner1Layer = Inner1Layer
        unless(member(inner1Layer legalLayers) inner1Layer = "M9")
        inner2Layer = Inner2Layer
        unless(member(inner2Layer legalLayers) inner2Layer = "M9")
        inner3Layer = Inner3Layer
        unless(member(inner3Layer legalLayers) inner3Layer = "M9")
        inner4Layer = Inner4Layer
        unless(member(inner4Layer legalLayers) inner4Layer = "M9")
        groundLayer = GroundLayer
        unless(member(groundLayer legalLayers) groundLayer = "M9")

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

        dbCreateRect(pcCellView list(groundLayer "drawing") list(list(gOuterLeft gOuterBottom) list(gInnerLeft gOuterTop)))
        dbCreateRect(pcCellView list(groundLayer "drawing") list(list(gInnerRight gOuterBottom) list(gOuterRight gOuterTop)))
        dbCreateRect(pcCellView list(groundLayer "drawing") list(list(gInnerLeft gOuterBottom) list(gInnerRight gInnerBottom)))
        dbCreateRect(pcCellView list(groundLayer "drawing") list(list(gInnerLeft gInnerTop) list(gInnerRight gOuterTop)))

        avssCx = outerPhysW / 2.0
        avssCy = (gOuterBottom + gInnerBottom) / 2.0
        avssNet = dbCreateNet(pcCellView "AVSS")
        dbCreateTerm(avssNet "AVSS" "inputOutput")
        avssFig = dbCreateRect(pcCellView list(groundLayer "pin")
          list(list(avssCx - 1.0 avssCy - 1.0) list(avssCx + 1.0 avssCy + 1.0)))
        dbCreatePin(avssNet avssFig "AVSS")

        outerPinGap = min(outerPinGap outerPhysW - 2.0 * pinSize)
        center = outerPhysW / 2.0
        leftGap = center - outerPinGap / 2.0
        rightGap = center + outerPinGap / 2.0
        pinY0 = max(0.0 (outerLineW - pinSize) / 2.0)
        pinY1 = pinY0 + pinSize
        dbCreateRect(pcCellView list(outerLayer "drawing") list(list(0.0 0.0) list(outerLineW outerPhysH)))
        dbCreateRect(pcCellView list(outerLayer "drawing") list(list(outerPhysW - outerLineW 0.0) list(outerPhysW outerPhysH)))
        dbCreateRect(pcCellView list(outerLayer "drawing") list(list(0.0 outerPhysH - outerLineW) list(outerPhysW outerPhysH)))
        dbCreateRect(pcCellView list(outerLayer "drawing") list(list(0.0 0.0) list(leftGap outerLineW)))
        dbCreateRect(pcCellView list(outerLayer "drawing") list(list(rightGap 0.0) list(outerPhysW outerLineW)))
        net = dbCreateNet(pcCellView "Outer_P1")
        dbCreateTerm(net "Outer_P1" "inputOutput")
        fig = dbCreateRect(pcCellView list(outerLayer "pin") list(list(leftGap - pinSize pinY0) list(leftGap pinY1)))
        dbCreatePin(net fig "Outer_P1")
        net = dbCreateNet(pcCellView "Outer_P2")
        dbCreateTerm(net "Outer_P2" "inputOutput")
        fig = dbCreateRect(pcCellView list(outerLayer "pin") list(list(rightGap pinY0) list(rightGap + pinSize pinY1)))
        dbCreatePin(net fig "Outer_P2")

        layers = list(inner1Layer inner2Layer inner3Layer inner4Layer)
        heights = list(pH1 pH2 pH3 pH4)
        y = innerY
        idx = 1
        foreach(h heights
          layer = car(layers)
          layers = cdr(layers)
          x0 = innerX
          y0 = y
          w = innerPhysW
          innerPinGap = min(innerPinGap w - 2.0 * pinSize)
          center = x0 + w / 2.0
          leftGap = center - innerPinGap / 2.0
          rightGap = center + innerPinGap / 2.0
          pinY0 = y0 + max(0.0 (innerLineW - pinSize) / 2.0)
          pinY1 = pinY0 + pinSize
          dbCreateRect(pcCellView list(layer "drawing") list(list(x0 y0) list(x0 + innerLineW y0 + h)))
          dbCreateRect(pcCellView list(layer "drawing") list(list(x0 + w - innerLineW y0) list(x0 + w y0 + h)))
          dbCreateRect(pcCellView list(layer "drawing") list(list(x0 y0 + h - innerLineW) list(x0 + w y0 + h)))
          dbCreateRect(pcCellView list(layer "drawing") list(list(x0 y0) list(leftGap y0 + innerLineW)))
          dbCreateRect(pcCellView list(layer "drawing") list(list(rightGap y0) list(x0 + w y0 + innerLineW)))
          term1 = sprintf(nil "Inner_P%d" (idx * 2 - 1))
          term2 = sprintf(nil "Inner_P%d" (idx * 2))
          net = dbCreateNet(pcCellView term1)
          dbCreateTerm(net term1 "inputOutput")
          fig = dbCreateRect(pcCellView list(layer "pin") list(list(leftGap - pinSize pinY0) list(leftGap pinY1)))
          dbCreatePin(net fig term1)
          net = dbCreateNet(pcCellView term2)
          dbCreateTerm(net term2 "inputOutput")
          fig = dbCreateRect(pcCellView list(layer "pin") list(list(rightGap pinY0) list(rightGap + pinSize pinY1)))
          dbCreatePin(net fig term2)
          y = y + h + innerCoilGap
          idx = idx + 1
        )
      )
    )
    RfpSplitXfmr4LayeredV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
