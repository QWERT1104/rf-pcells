; SPDX-License-Identifier: MIT
; Figure-eight inductor with switch leads and dedicated landing pads.
; rfpInstallFigure8Switch("YourScratchLib") creates RFP_Figure8Switch_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

procedure(RfpFigure8SwitchV1Callback()
  "{let((grid)
      grid = 200.0
      cdfgData->InnerW->value = max(30.0 min(600.0 cdfgData->InnerW->value))
      cdfgData->InnerH->value = max(30.0 min(400.0 cdfgData->InnerH->value))
      cdfgData->LineW->value = max(2.0 min(36.0 cdfgData->LineW->value))
      cdfgData->PinGap->value = max(2.0 min(36.0 cdfgData->PinGap->value))
      cdfgData->M8LineW->value = max(0.4 min(6.0 cdfgData->M8LineW->value))
      cdfgData->M8PinSize->value = max(0.4 min(2.0 cdfgData->M8PinSize->value))
      cdfgData->GroundGap->value = max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->GroundWidth->value = max(12.0 min(24.0 cdfgData->GroundWidth->value))
      cdfgData->InnerW->value = pcRound(cdfgData->InnerW->value * grid) / grid
      cdfgData->InnerH->value = pcRound(cdfgData->InnerH->value * grid) / grid
      cdfgData->LineW->value = pcRound(cdfgData->LineW->value * grid) / grid
      cdfgData->PinGap->value = pcRound(cdfgData->PinGap->value * grid) / grid
      cdfgData->M8LineW->value = pcRound(cdfgData->M8LineW->value * grid) / grid
      cdfgData->M8PinSize->value = pcRound(cdfgData->M8PinSize->value * grid) / grid
      cdfgData->GroundGap->value = pcRound(cdfgData->GroundGap->value * grid) / grid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * grid) / grid
    }"
)

procedure(RfpFigure8SwitchV1CreateCdf(libName cellName)
  let((cell cdf cb old p layerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("InnerW" "InnerH" "LineW" "PinGap" "M8LineW" "M8PinSize" "GroundGap" "GroundWidth" "GroundLayer")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpFigure8SwitchV1Callback()
    layerChoices = list("M8" "M9" "AP")
    p = cdfCreateParam(cdf ?name "InnerW" ?prompt "InnerW" ?type "float" ?defValue 50.0 ?callback cb)
    p~>minValue = 30.0
    p~>maxValue = 600.0
    p = cdfCreateParam(cdf ?name "InnerH" ?prompt "InnerH" ?type "float" ?defValue 50.0 ?callback cb)
    p~>minValue = 30.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "LineW" ?prompt "LineW" ?type "float" ?defValue 12.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 36.0
    p = cdfCreateParam(cdf ?name "PinGap" ?prompt "PinGap" ?type "float" ?defValue 2.0 ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 36.0
    p = cdfCreateParam(cdf ?name "M8LineW" ?prompt "M8LineW" ?type "float" ?defValue 1.0 ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 6.0
    p = cdfCreateParam(cdf ?name "M8PinSize" ?prompt "M8PinSize" ?type "float" ?defValue 1.0 ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 2.0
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

procedure(rfpInstallFigure8Switch(libName)
  let((lib cellName)
    cellName = "RFP_Figure8Switch_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (InnerW float 50.0)
        (InnerH float 50.0)
        (LineW float 12.0)
        (PinGap float 2.0)
        (M8LineW float 1.0)
        (M8PinSize float 1.0)
        (GroundGap float 24.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
      )
      prog(()
        unless(isCallable('RfpFigure8SwitchV1ClampAndRound)
          procedure(RfpFigure8SwitchV1ClampAndRound(value default minVal maxVal grid)
            let((v)
              v = value
              unless(numberp(v) v = default)
              pcRound(max(minVal min(maxVal v)) * grid) / grid
            )
          )
        )

        unless(isCallable('RfpFigure8SwitchV1CreateRect)
          procedure(RfpFigure8SwitchV1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp list(list(min(x0 x1) min(y0 y1)) list(max(x0 x1) max(y0 y1))))
          )
        )

        unless(isCallable('RfpFigure8SwitchV1AssignNet)
          procedure(RfpFigure8SwitchV1AssignNet(fig net)
            when(fig && net
              errset(fig~>net = net t)
            )
            fig
          )
        )

        unless(isCallable('RfpFigure8SwitchV1CreatePin)
          procedure(RfpFigure8SwitchV1CreatePin(cv termName layer x0 y0 x1 y1)
            let((net term fig)
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpFigure8SwitchV1CreateRect(cv list(layer "pin") x0 y0 x1 y1)
              dbCreatePin(net fig termName)
              list(net fig)
            )
          )
        )

        unless(isCallable('RfpFigure8SwitchV1Contact)
          procedure(RfpFigure8SwitchV1Contact(cv key x y width height net)
            let((name vd via box)
              name=case(key
                ("M8_M9" "RFP_MAP_M8_M9")
                (t error("Unknown via pair %s\n" key)))
              vd=techFindViaDefByName(techGetTechFile(cv) name)
              unless(vd error("Configure the technology mapping for %s\n" key))
              via=dbCreateVia(cv vd list(x y) "R0")
              unless(via error("Failed to place %s\n" key))
              box=via~>bBox
              unless(xCoord(lowerLeft(box))>=x-width/2.0-0.0001 &&
                     xCoord(upperRight(box))<=x+width/2.0+0.0001 &&
                     yCoord(lowerLeft(box))>=y-height/2.0-0.0001 &&
                     yCoord(upperRight(box))<=y+height/2.0+0.0001
                error("Via %s exceeds its landing. Increase the metal overlap.\n" key))
              when(net via~>net=net)
              via)))
        unless(isCallable('RfpFigure8SwitchV1ViaArea)
          procedure(RfpFigure8SwitchV1ViaArea(cv net x0 y0 x1 y1)
            RfpFigure8SwitchV1Contact(cv "M8_M9" (x0+x1)/2.0 (y0+y1)/2.0 abs(x1-x0) abs(y1-y0) net)))
        let((pinSize grid legalLayers w h lineW pinGap m8LineW m8PinSize m8ViaW
            groundGap groundWidth groundLayer outerW outerH totalH centerX
            leftGap rightGap pinY0 pinY1 topPinY0 topPinY1 ctX0 ctX1 ctY0 ctY1
            gInnerLeft gInnerRight gInnerBottom gInnerTop gOuterLeft gOuterRight gOuterBottom gOuterTop
            avssCx avssCy avssData avssNet groundFig
            p1Data p2Data p3Data p4Data ctData p1Net p2Net p3Net p4Net ctNet middleFig
            fig leftM8X0 leftM8X1 rightM8X0 rightM8X1 leftPadX0 leftPadX1 rightPadX0 rightPadX1
            bottomM8Y0 bottomM8Y1 topM8Y0 topM8Y1 topViaY0 topViaY1
            sw1Cx sw2Cx sw3Cy swTopCy swHalf)
        pinSize = 2.0
        grid = 200.0
        legalLayers = list("M8" "M9" "AP")

        w = RfpFigure8SwitchV1ClampAndRound(InnerW 50.0 30.0 600.0 grid)
        h = RfpFigure8SwitchV1ClampAndRound(InnerH 50.0 30.0 400.0 grid)
        lineW = RfpFigure8SwitchV1ClampAndRound(LineW 12.0 2.0 36.0 grid)
        pinGap = RfpFigure8SwitchV1ClampAndRound(PinGap 2.0 2.0 36.0 grid)
        m8LineW = RfpFigure8SwitchV1ClampAndRound(M8LineW 1.0 0.4 6.0 grid)
        m8PinSize = RfpFigure8SwitchV1ClampAndRound(M8PinSize 1.0 0.4 2.0 grid)
        groundGap = RfpFigure8SwitchV1ClampAndRound(GroundGap 24.0 12.0 24.0 grid)
        groundWidth = RfpFigure8SwitchV1ClampAndRound(GroundWidth 12.0 12.0 24.0 grid)
        groundLayer = GroundLayer
        unless(member(groundLayer legalLayers) groundLayer = "M9")


        m8ViaW = max(1.0 m8LineW)

        outerW = w + lineW
        outerH = h + lineW
        totalH = 2.0 * outerH
        centerX = outerW / 2.0
        leftGap = centerX - pinGap / 2.0
        rightGap = centerX + pinGap / 2.0
        when(leftGap < max(pinSize m8ViaW)
          leftGap = max(pinSize m8ViaW)
          rightGap = leftGap + pinGap
        )
        when(rightGap + max(pinSize m8ViaW) > outerW
          rightGap = outerW - max(pinSize m8ViaW)
          leftGap = rightGap - pinGap
        )

        pinY0 = (lineW - pinSize) / 2.0
        pinY1 = pinY0 + pinSize
        topPinY0 = totalH - pinY1
        topPinY1 = totalH - pinY0
        ctX0 = centerX - pinSize / 2.0
        ctX1 = centerX + pinSize / 2.0
        ctY0 = h + lineW - pinSize / 2.0
        ctY1 = ctY0 + pinSize

        gInnerLeft = 0.0 - groundGap
        gInnerBottom = 0.0 - groundGap
        gInnerRight = outerW + groundGap
        gInnerTop = totalH + groundGap
        gOuterLeft = gInnerLeft - groundWidth
        gOuterBottom = gInnerBottom - groundWidth
        gOuterRight = gInnerRight + groundWidth
        gOuterTop = gInnerTop + groundWidth

        avssCx = outerW / 2.0
        avssCy = (gOuterBottom + gInnerBottom) / 2.0
        avssData = RfpFigure8SwitchV1CreatePin(pcCellView "AVSS" groundLayer
          avssCx - 1.0 avssCy - 1.0 avssCx + 1.0 avssCy + 1.0)
        avssNet = car(avssData)
        groundFig = RfpFigure8SwitchV1CreateRect(pcCellView list(groundLayer "drawing") gOuterLeft gOuterBottom gInnerLeft gOuterTop)
        RfpFigure8SwitchV1AssignNet(groundFig avssNet)
        groundFig = RfpFigure8SwitchV1CreateRect(pcCellView list(groundLayer "drawing") gInnerRight gOuterBottom gOuterRight gOuterTop)
        RfpFigure8SwitchV1AssignNet(groundFig avssNet)
        groundFig = RfpFigure8SwitchV1CreateRect(pcCellView list(groundLayer "drawing") gInnerLeft gOuterBottom gInnerRight gInnerBottom)
        RfpFigure8SwitchV1AssignNet(groundFig avssNet)
        groundFig = RfpFigure8SwitchV1CreateRect(pcCellView list(groundLayer "drawing") gInnerLeft gInnerTop gInnerRight gOuterTop)
        RfpFigure8SwitchV1AssignNet(groundFig avssNet)

        RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") 0.0 0.0 lineW totalH)
        RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") outerW - lineW 0.0 outerW totalH)
        middleFig = RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") 0.0 h outerW h + 2.0 * lineW)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") 0.0 0.0 leftGap lineW)
        p3Data = RfpFigure8SwitchV1CreatePin(pcCellView "P3" "M9" leftGap - pinSize pinY0 leftGap pinY1)
        p3Net = car(p3Data)
        RfpFigure8SwitchV1AssignNet(fig p3Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") rightGap 0.0 outerW lineW)
        p4Data = RfpFigure8SwitchV1CreatePin(pcCellView "P4" "M9" rightGap pinY0 rightGap + pinSize pinY1)
        p4Net = car(p4Data)
        RfpFigure8SwitchV1AssignNet(fig p4Net)

        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") 0.0 totalH - lineW leftGap totalH)
        p1Data = RfpFigure8SwitchV1CreatePin(pcCellView "P1" "M9" leftGap - pinSize topPinY0 leftGap topPinY1)
        p1Net = car(p1Data)
        RfpFigure8SwitchV1AssignNet(fig p1Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M9" "drawing") rightGap totalH - lineW outerW totalH)
        p2Data = RfpFigure8SwitchV1CreatePin(pcCellView "P2" "M9" rightGap topPinY0 rightGap + pinSize topPinY1)
        p2Net = car(p2Data)
        RfpFigure8SwitchV1AssignNet(fig p2Net)

        ctData = RfpFigure8SwitchV1CreatePin(pcCellView "CT" "M9" ctX0 ctY0 ctX1 ctY1)
        ctNet = car(ctData)
        RfpFigure8SwitchV1AssignNet(middleFig ctNet)

        leftM8X0 = leftGap - m8LineW
        leftM8X1 = leftGap
        rightM8X0 = rightGap
        rightM8X1 = rightGap + m8LineW
        leftPadX0 = leftGap - m8ViaW
        leftPadX1 = leftGap
        rightPadX0 = rightGap
        rightPadX1 = rightGap + m8ViaW
        bottomM8Y0 = 0.0
        bottomM8Y1 = h
        topM8Y0 = h + 2.0 * lineW
        topM8Y1 = totalH
        topViaY0 = totalH - lineW
        topViaY1 = totalH

        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") leftM8X0 topM8Y0 leftM8X1 topM8Y1)
        RfpFigure8SwitchV1AssignNet(fig p1Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") rightM8X0 topM8Y0 rightM8X1 topM8Y1)
        RfpFigure8SwitchV1AssignNet(fig p2Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") leftM8X0 bottomM8Y0 leftM8X1 bottomM8Y1)
        RfpFigure8SwitchV1AssignNet(fig p3Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") rightM8X0 bottomM8Y0 rightM8X1 bottomM8Y1)
        RfpFigure8SwitchV1AssignNet(fig p4Net)

        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") leftPadX0 topViaY0 leftPadX1 topViaY1)
        RfpFigure8SwitchV1AssignNet(fig p1Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") rightPadX0 topViaY0 rightPadX1 topViaY1)
        RfpFigure8SwitchV1AssignNet(fig p2Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") leftPadX0 0.0 leftPadX1 lineW)
        RfpFigure8SwitchV1AssignNet(fig p3Net)
        fig = RfpFigure8SwitchV1CreateRect(pcCellView list("M8" "drawing") rightPadX0 0.0 rightPadX1 lineW)
        RfpFigure8SwitchV1AssignNet(fig p4Net)

        sw1Cx = (leftM8X0 + leftM8X1) / 2.0
        sw2Cx = (rightM8X0 + rightM8X1) / 2.0
        swTopCy = topM8Y0 + m8PinSize / 2.0
        sw3Cy = h - m8PinSize / 2.0
        swHalf = m8PinSize / 2.0

        RfpFigure8SwitchV1CreatePin(pcCellView "SW1" "M8" sw1Cx - swHalf swTopCy - swHalf sw1Cx + swHalf swTopCy + swHalf)
        RfpFigure8SwitchV1CreatePin(pcCellView "SW2" "M8" sw2Cx - swHalf swTopCy - swHalf sw2Cx + swHalf swTopCy + swHalf)
        RfpFigure8SwitchV1CreatePin(pcCellView "SW3" "M8" sw1Cx - swHalf sw3Cy - swHalf sw1Cx + swHalf sw3Cy + swHalf)
        RfpFigure8SwitchV1CreatePin(pcCellView "SW4" "M8" sw2Cx - swHalf sw3Cy - swHalf sw2Cx + swHalf sw3Cy + swHalf)

        RfpFigure8SwitchV1ViaArea(pcCellView p1Net leftPadX0 topViaY0 leftPadX1 topViaY1)
        RfpFigure8SwitchV1ViaArea(pcCellView p2Net rightPadX0 topViaY0 rightPadX1 topViaY1)
        RfpFigure8SwitchV1ViaArea(pcCellView p3Net leftPadX0 0.0 leftPadX1 lineW)
        RfpFigure8SwitchV1ViaArea(pcCellView p4Net rightPadX0 0.0 rightPadX1 lineW)
        )
      )
    )
    RfpFigure8SwitchV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
