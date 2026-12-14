; SPDX-License-Identifier: MIT
; Upper finger capacitor over a fine-pitch stack with an enclosing ground ring.
; rfpInstallGuardedStackedMom("YourScratchLib") creates RFP_GuardedStackedMom_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

procedure(RfpGuardedStackedMomV1Callback()
  "{let((m8Grid cfGrid n m8Gap m8Width m8Len m8PlateH cfPlateH plateLen internalH cfWidth cfGap verticalGap maxCfWidth maxCfGap maxVerticalGap bottomM groundGap groundWidth)
      m8Grid = 100.0
      cfGrid = 200.0
      n = max(1 min(400 fix(cdfgData->fingers_per_plate->value)))
      m8Gap = pcRound(max(0.4 min(400.0 cdfgData->finger_gap->value)) * m8Grid) / m8Grid
      m8Width = pcRound(max(0.4 min(400.0 cdfgData->finger_width->value)) * m8Grid) / m8Grid
      m8Len = pcRound(max(2.0 min(400.0 cdfgData->finger_length->value)) * m8Grid) / m8Grid
      m8PlateH = pcRound(max(1.0 min(400.0 cdfgData->plate_height->value)) * m8Grid) / m8Grid
      cfPlateH = pcRound(max(1.0 min(400.0 cdfgData->cfmom_plate_height->value)) * cfGrid) / cfGrid
      cfPlateH = min(cfPlateH m8PlateH)
      plateLen = 2*n*m8Width + (2*n-1)*m8Gap
      internalH = m8Len + m8Gap

      cfWidth = pcRound(max(0.05 min(400.0 cdfgData->cfmom_finger_width->value)) * cfGrid) / cfGrid
      maxCfWidth = max(0.05 min(400.0 (plateLen - 0.05) / 2.0))
      cfWidth = min(cfWidth pcRound(maxCfWidth * cfGrid) / cfGrid)
      cfGap = pcRound(max(0.05 min(400.0 cdfgData->cfmom_finger_gap->value)) * cfGrid) / cfGrid
      maxCfGap = max(0.05 min(400.0 (plateLen - 2.0*cfWidth)))
      cfGap = min(cfGap pcRound(maxCfGap * cfGrid) / cfGrid)
      verticalGap = pcRound(max(0.05 min(400.0 cdfgData->cfmom_vertical_plate_gap->value)) * cfGrid) / cfGrid
      maxVerticalGap = max(0.05 min(400.0 (internalH - 1.0)))
      verticalGap = min(verticalGap pcRound(maxVerticalGap * cfGrid) / cfGrid)
      bottomM = max(1 min(7 fix(cdfgData->cfmom_bottom_metal->value)))
      groundGap = pcRound(max(12.0 min(24.0 cdfgData->ground_gap->value)) * cfGrid) / cfGrid
      groundWidth = pcRound(max(12.0 min(24.0 cdfgData->ground_width->value)) * cfGrid) / cfGrid

      cdfgData->fingers_per_plate->value = n
      cdfgData->finger_gap->value = m8Gap
      cdfgData->finger_width->value = m8Width
      cdfgData->finger_length->value = m8Len
      cdfgData->plate_height->value = m8PlateH
      cdfgData->cfmom_plate_height->value = cfPlateH
      cdfgData->cfmom_finger_width->value = cfWidth
      cdfgData->cfmom_finger_gap->value = cfGap
      cdfgData->cfmom_vertical_plate_gap->value = verticalGap
      cdfgData->cfmom_bottom_metal->value = bottomM
      cdfgData->ground_gap->value = groundGap
      cdfgData->ground_width->value = groundWidth
    }"
)

procedure(RfpGuardedStackedMomV1CreateCdf(libName cellName)
  let((cell cdf cb old p layerChoices)
    cell = ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s for CDF creation\n" libName cellName))
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf cdf = cdfCreateBaseCellCDF(cell))
    foreach(paramName list(
        "fingers_per_plate" "finger_gap" "finger_width" "finger_length" "plate_height"
        "cfmom_plate_height" "cfmom_finger_gap" "cfmom_finger_width"
        "cfmom_vertical_plate_gap" "cfmom_bottom_metal"
        "ground_gap" "ground_width" "ground_layer")
      old = cdfFindParamByName(cdf paramName)
      when(old cdfDeleteParam(old))
    )
    cb = RfpGuardedStackedMomV1Callback()
    layerChoices = list("M8" "M9" "AP")
    p = cdfCreateParam(cdf ?name "fingers_per_plate" ?prompt "M8 Fingers Per Plate" ?type "int" ?defValue 5 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 400
    p = cdfCreateParam(cdf ?name "finger_gap" ?prompt "M8 Finger Edge/Tip Gap" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "finger_width" ?prompt "M8 Finger Width" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "finger_length" ?prompt "M8 Finger Length" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "plate_height" ?prompt "M8 Plate Height" ?type "float" ?defValue 1.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "cfmom_plate_height" ?prompt "CFMOM Plate Height (<= M8)" ?type "float" ?defValue 1.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "cfmom_finger_gap" ?prompt "CFMOM Horizontal Finger Gap" ?type "float" ?defValue 0.05 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.05
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "cfmom_finger_width" ?prompt "CFMOM Finger Width" ?type "float" ?defValue 0.05 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.05
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "cfmom_vertical_plate_gap" ?prompt "CFMOM Vertical Finger-to-Plate Gap" ?type "float" ?defValue 0.12 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.05
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "cfmom_bottom_metal" ?prompt "CFMOM Bottom Metal (1=M1 ... 7=M7)" ?type "int" ?defValue 2 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 7
    p = cdfCreateParam(cdf ?name "ground_gap" ?prompt "AVSS Ring Gap From Capacitor Boundary" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    p = cdfCreateParam(cdf ?name "ground_width" ?prompt "AVSS Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 12.0
    p~>maxValue = 24.0
    cdfCreateParam(cdf ?name "ground_layer" ?prompt "AVSS Ring Layer" ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallGuardedStackedMom(libName)
  let((lib cellName)
    cellName = "RFP_GuardedStackedMom_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (fingers_per_plate int 5)
        (finger_gap float 0.4)
        (finger_width float 0.4)
        (finger_length float 2.0)
        (plate_height float 1.0)
        (cfmom_plate_height float 1.0)
        (cfmom_finger_gap float 0.05)
        (cfmom_finger_width float 0.05)
        (cfmom_vertical_plate_gap float 0.12)
        (cfmom_bottom_metal int 2)
        (ground_gap float 24.0)
        (ground_width float 12.0)
        (ground_layer string "M9")
      )
      prog(()
        unless(isCallable('RfpGuardedStackedMomV1Snap)
          procedure(RfpGuardedStackedMomV1Snap(v grid)
            pcRound(v * grid) / grid
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1Clamp)
          procedure(RfpGuardedStackedMomV1Clamp(v default minVal maxVal grid)
            let((x)
              x = v
              unless(numberp(x) x = default)
              RfpGuardedStackedMomV1Snap(max(minVal min(maxVal x)) grid)
            )
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1ClampInt)
          procedure(RfpGuardedStackedMomV1ClampInt(v default minVal maxVal)
            let((x)
              x = v
              unless(numberp(x) x = default)
              max(minVal min(maxVal fix(x)))
            )
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1Rect)
          procedure(RfpGuardedStackedMomV1Rect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpGuardedStackedMomV1Snap(min(x0 x1) 200.0)
                        RfpGuardedStackedMomV1Snap(min(y0 y1) 200.0))
                   list(RfpGuardedStackedMomV1Snap(max(x0 x1) 200.0)
                        RfpGuardedStackedMomV1Snap(max(y0 y1) 200.0))))
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1Net)
          procedure(RfpGuardedStackedMomV1Net(cv netName)
            let((net)
              net = nil
              foreach(existingNet cv~>nets
                when(equal(existingNet~>name netName) net = existingNet))
              unless(net net = dbCreateNet(cv netName))
              net
            )
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1Term)
          procedure(RfpGuardedStackedMomV1Term(cv termName)
            let((net term)
              net = RfpGuardedStackedMomV1Net(cv termName)
              term = nil
              foreach(existingTerm cv~>terminals
                when(equal(existingTerm~>name termName) term = existingTerm))
              unless(term term = dbCreateTerm(net termName "inputOutput"))
              list(net term)
            )
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1NetRect)
          procedure(RfpGuardedStackedMomV1NetRect(cv lpp x0 y0 x1 y1 net)
            let((fig)
              fig = RfpGuardedStackedMomV1Rect(cv lpp x0 y0 x1 y1)
              when(fig && net errset(fig~>net = net t))
              fig
            )
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1Pin)
          procedure(RfpGuardedStackedMomV1Pin(cv layer x0 y0 x1 y1 net)
            let((fig pin)
              fig = RfpGuardedStackedMomV1NetRect(cv list(layer "pin") x0 y0 x1 y1 net)
              pin = dbCreatePin(net fig)
              list(fig pin)
            )
          )
        )
        unless(isCallable('RfpGuardedStackedMomV1Contact)
          procedure(RfpGuardedStackedMomV1Contact(cv key x y width height net)
            let((name vd via box)
              name=case(key
                ("M1_M2" "RFP_MAP_M1_M2")
                ("M2_M3" "RFP_MAP_M2_M3")
                ("M3_M4" "RFP_MAP_M3_M4")
                ("M4_M5" "RFP_MAP_M4_M5")
                ("M5_M6" "RFP_MAP_M5_M6")
                ("M6_M7" "RFP_MAP_M6_M7")
                ("M7_M8" "RFP_MAP_M7_M8")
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
        let((m8N m8Gap m8Width m8Len m8H cfH bottomM m8Total m8Pitch plateLen halfPlate
              internalH topPlateBottom topPlateTop m8MinusFingerTop m8PlusFingerBottom
              cfBottomY0 cfBottomY1 cfTopY0 cfTopY1 cfWidth cfGap verticalGap
              maxCfWidth maxCfGap maxVerticalGap cfRaw cfTotal cfPitch cfSpan cfHalf
              cfLen cfMinusFingerTop cfPlusFingerBottom p1Info p2Info avssInfo p1Net p2Net avssNet
              i x0 x1 layer metalIndex pinY lowerM viaDefName
              lowerViaY upperViaY groundGap groundW groundLayer
              mainLeft mainRight mainBottom mainTop groundInnerLeft groundInnerRight
              groundInnerBottom groundInnerTop groundOuterLeft groundOuterRight
              groundOuterBottom groundOuterTop avssY0 avssY1)
          m8N = RfpGuardedStackedMomV1ClampInt(fingers_per_plate 5 1 400)
          m8Gap = RfpGuardedStackedMomV1Clamp(finger_gap 0.4 0.4 400.0 100.0)
          m8Width = RfpGuardedStackedMomV1Clamp(finger_width 0.4 0.4 400.0 100.0)
          m8Len = RfpGuardedStackedMomV1Clamp(finger_length 2.0 2.0 400.0 100.0)
          m8H = RfpGuardedStackedMomV1Clamp(plate_height 1.0 1.0 400.0 100.0)
          cfH = RfpGuardedStackedMomV1Clamp(cfmom_plate_height 1.0 1.0 400.0 200.0)
          cfH = min(cfH m8H)
          bottomM = RfpGuardedStackedMomV1ClampInt(cfmom_bottom_metal 2 1 7)
          groundGap = RfpGuardedStackedMomV1Clamp(ground_gap 24.0 12.0 24.0 200.0)
          groundW = RfpGuardedStackedMomV1Clamp(ground_width 12.0 12.0 24.0 200.0)
          groundLayer = if(member(ground_layer list("M8" "M9" "AP")) then ground_layer else "M9")
          m8Total = 2 * m8N
          m8Pitch = RfpGuardedStackedMomV1Snap(m8Width + m8Gap 200.0)
          plateLen = RfpGuardedStackedMomV1Snap(m8Total * m8Width + (m8Total - 1) * m8Gap 200.0)
          halfPlate = RfpGuardedStackedMomV1Snap(plateLen / 2.0 200.0)
          internalH = RfpGuardedStackedMomV1Snap(m8Len + m8Gap 200.0)
          topPlateBottom = RfpGuardedStackedMomV1Snap(m8H + internalH 200.0)
          topPlateTop = RfpGuardedStackedMomV1Snap(topPlateBottom + m8H 200.0)
          m8MinusFingerTop = RfpGuardedStackedMomV1Snap(m8H + m8Len 200.0)
          m8PlusFingerBottom = RfpGuardedStackedMomV1Snap(topPlateBottom - m8Len 200.0)

          cfBottomY0 = RfpGuardedStackedMomV1Snap(m8H - cfH 200.0)
          cfBottomY1 = m8H
          cfTopY0 = topPlateBottom
          cfTopY1 = RfpGuardedStackedMomV1Snap(topPlateBottom + cfH 200.0)

          cfWidth = RfpGuardedStackedMomV1Clamp(cfmom_finger_width 0.05 0.05 400.0 200.0)
          maxCfWidth = max(0.05 min(400.0 (plateLen - 0.05) / 2.0))
          cfWidth = min(cfWidth RfpGuardedStackedMomV1Snap(maxCfWidth 200.0))
          cfGap = RfpGuardedStackedMomV1Clamp(cfmom_finger_gap 0.05 0.05 400.0 200.0)
          maxCfGap = max(0.05 min(400.0 (plateLen - 2.0 * cfWidth)))
          cfGap = min(cfGap RfpGuardedStackedMomV1Snap(maxCfGap 200.0))
          cfRaw = max(2 fix((plateLen + cfGap + 0.000001) / (cfWidth + cfGap)))
          cfTotal = max(2 min(800 (2 * fix(cfRaw / 2))))
          cfPitch = RfpGuardedStackedMomV1Snap(cfWidth + cfGap 200.0)
          cfSpan = RfpGuardedStackedMomV1Snap(cfTotal * cfWidth + (cfTotal - 1) * cfGap 200.0)
          cfHalf = RfpGuardedStackedMomV1Snap(cfSpan / 2.0 200.0)
          verticalGap = RfpGuardedStackedMomV1Clamp(cfmom_vertical_plate_gap 0.12 0.05 400.0 200.0)
          maxVerticalGap = max(0.05 min(400.0 (internalH - 1.0)))
          verticalGap = min(verticalGap RfpGuardedStackedMomV1Snap(maxVerticalGap 200.0))
          cfLen = RfpGuardedStackedMomV1Snap(internalH - verticalGap 200.0)
          cfMinusFingerTop = RfpGuardedStackedMomV1Snap(m8H + cfLen 200.0)
          cfPlusFingerBottom = RfpGuardedStackedMomV1Snap(topPlateBottom - cfLen 200.0)

          p1Info = RfpGuardedStackedMomV1Term(pcCellView "P1")
          p2Info = RfpGuardedStackedMomV1Term(pcCellView "P2")
          avssInfo = RfpGuardedStackedMomV1Term(pcCellView "AVSS")
          p1Net = car(p1Info)
          p2Net = car(p2Info)
          avssNet = car(avssInfo)

          for(metalIndex bottomM 7
            layer = sprintf(nil "M%d" metalIndex)
            for(i 0 (cfTotal - 1)
              x0 = RfpGuardedStackedMomV1Snap(0.0 - cfHalf + i * cfPitch 200.0)
              x1 = RfpGuardedStackedMomV1Snap(x0 + cfWidth 200.0)
              if(mod(i 2) == 0 then
                RfpGuardedStackedMomV1NetRect(pcCellView list(layer "drawing")
                  x0 cfBottomY1 x1 cfMinusFingerTop p2Net)
              else
                RfpGuardedStackedMomV1NetRect(pcCellView list(layer "drawing")
                  x0 cfPlusFingerBottom x1 cfTopY0 p1Net))
            )
            RfpGuardedStackedMomV1NetRect(pcCellView list(layer "drawing")
              (0.0 - halfPlate) cfBottomY0 halfPlate cfBottomY1 p2Net)
            RfpGuardedStackedMomV1NetRect(pcCellView list(layer "drawing")
              (0.0 - halfPlate) cfTopY0 halfPlate cfTopY1 p1Net)
          )

          for(i 0 (m8Total - 1)
            x0 = RfpGuardedStackedMomV1Snap(0.0 - halfPlate + i * m8Pitch 200.0)
            x1 = RfpGuardedStackedMomV1Snap(x0 + m8Width 200.0)
            if(mod(i 2) == 0 then
              RfpGuardedStackedMomV1NetRect(pcCellView list("M8" "drawing")
                x0 m8H x1 m8MinusFingerTop p2Net)
            else
              RfpGuardedStackedMomV1NetRect(pcCellView list("M8" "drawing")
                x0 m8PlusFingerBottom x1 topPlateBottom p1Net))
          )
          RfpGuardedStackedMomV1NetRect(pcCellView list("M8" "drawing")
            (0.0 - halfPlate) 0.0 halfPlate m8H p2Net)
          RfpGuardedStackedMomV1NetRect(pcCellView list("M8" "drawing")
            (0.0 - halfPlate) topPlateBottom halfPlate topPlateTop p1Net)
          pinY = RfpGuardedStackedMomV1Snap((m8H - 0.4) / 2.0 200.0)
          RfpGuardedStackedMomV1NetRect(pcCellView list("M8" "drawing")
            -0.2 pinY 0.2 (pinY + 0.4) p2Net)
          RfpGuardedStackedMomV1Pin(pcCellView "M8" -0.2 pinY 0.2 (pinY + 0.4) p2Net)
          pinY = RfpGuardedStackedMomV1Snap(topPlateBottom + (m8H - 0.4) / 2.0 200.0)
          RfpGuardedStackedMomV1NetRect(pcCellView list("M8" "drawing")
            -0.2 pinY 0.2 (pinY + 0.4) p1Net)
          RfpGuardedStackedMomV1Pin(pcCellView "M8" -0.2 pinY 0.2 (pinY + 0.4) p1Net)

          lowerViaY = RfpGuardedStackedMomV1Snap((cfBottomY0 + cfBottomY1) / 2.0 200.0)
          upperViaY = RfpGuardedStackedMomV1Snap((cfTopY0 + cfTopY1) / 2.0 200.0)
          for(lowerM bottomM 7
                viaDefName = sprintf(nil "M%d_M%d" lowerM (lowerM + 1))
            RfpGuardedStackedMomV1Contact(pcCellView viaDefName 0.0 lowerViaY plateLen cfH p2Net)
            RfpGuardedStackedMomV1Contact(pcCellView viaDefName 0.0 upperViaY plateLen cfH p1Net)
          )

          mainLeft = 0.0 - halfPlate
          mainRight = halfPlate
          mainBottom = 0.0
          mainTop = topPlateTop
          groundInnerLeft = RfpGuardedStackedMomV1Snap(mainLeft - groundGap 200.0)
          groundInnerRight = RfpGuardedStackedMomV1Snap(mainRight + groundGap 200.0)
          groundInnerBottom = RfpGuardedStackedMomV1Snap(mainBottom - groundGap 200.0)
          groundInnerTop = RfpGuardedStackedMomV1Snap(mainTop + groundGap 200.0)
          groundOuterLeft = RfpGuardedStackedMomV1Snap(groundInnerLeft - groundW 200.0)
          groundOuterRight = RfpGuardedStackedMomV1Snap(groundInnerRight + groundW 200.0)
          groundOuterBottom = RfpGuardedStackedMomV1Snap(groundInnerBottom - groundW 200.0)
          groundOuterTop = RfpGuardedStackedMomV1Snap(groundInnerTop + groundW 200.0)
          RfpGuardedStackedMomV1NetRect(pcCellView list(groundLayer "drawing")
            groundOuterLeft groundOuterBottom groundInnerLeft groundOuterTop avssNet)
          RfpGuardedStackedMomV1NetRect(pcCellView list(groundLayer "drawing")
            groundInnerRight groundOuterBottom groundOuterRight groundOuterTop avssNet)
          RfpGuardedStackedMomV1NetRect(pcCellView list(groundLayer "drawing")
            groundInnerLeft groundOuterBottom groundInnerRight groundInnerBottom avssNet)
          RfpGuardedStackedMomV1NetRect(pcCellView list(groundLayer "drawing")
            groundInnerLeft groundInnerTop groundInnerRight groundOuterTop avssNet)
          avssY0 = RfpGuardedStackedMomV1Snap(groundOuterBottom + (groundW - 2.0) / 2.0 200.0)
          avssY1 = RfpGuardedStackedMomV1Snap(avssY0 + 2.0 200.0)
          RfpGuardedStackedMomV1Pin(pcCellView groundLayer -1.0 avssY0 1.0 avssY1 avssNet)
        )
      )
    )
    RfpGuardedStackedMomV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
