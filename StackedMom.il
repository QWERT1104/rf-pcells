; SPDX-License-Identifier: MIT
; Interdigitated plates spanning a selectable range of adjacent metal layers.
; rfpInstallStackedMom("YourScratchLib") creates RFP_StackedMom_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

procedure(RfpStackedMomV1Callback()
  "{let((grid startM stopM plateH)
      grid = 100.0
      cdfgData->fingers_per_plate->value = max(1 min(400 fix(cdfgData->fingers_per_plate->value)))
      cdfgData->finger_gap->value = max(0.05 min(400.0 cdfgData->finger_gap->value))
      cdfgData->finger_width->value = max(0.05 min(400.0 cdfgData->finger_width->value))
      cdfgData->finger_length->value = max(1.0 min(400.0 cdfgData->finger_length->value))
      cdfgData->plate_height->value = max(0.05 min(400.0 cdfgData->plate_height->value))
      cdfgData->finger_gap->value = pcRound(cdfgData->finger_gap->value * grid) / grid
      cdfgData->finger_width->value = pcRound(cdfgData->finger_width->value * grid) / grid
      cdfgData->finger_length->value = pcRound(cdfgData->finger_length->value * grid) / grid
      cdfgData->plate_height->value = pcRound(cdfgData->plate_height->value * grid) / grid
      startM = max(1 min(7 fix(cdfgData->start_metal->value)))
      stopM = max(1 min(7 fix(cdfgData->stop_metal->value)))
      when(stopM < startM stopM = startM)
      plateH = cdfgData->plate_height->value
      when(startM < stopM && plateH < 0.25 plateH = 0.25)
      cdfgData->start_metal->value = startM
      cdfgData->stop_metal->value = stopM
      cdfgData->plate_height->value = plateH
    }"
)

procedure(RfpStackedMomV1CreateCdf(libName cellName)
  let((cell cdf cb old p)
    cell = ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s for CDF creation\n" libName cellName))
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf cdf = cdfCreateBaseCellCDF(cell))
    foreach(paramName list(
        "fingers_per_plate" "finger_gap" "finger_width" "finger_length"
        "plate_height" "start_metal" "stop_metal")
      old = cdfFindParamByName(cdf paramName)
      when(old cdfDeleteParam(old))
    )
    cb = RfpStackedMomV1Callback()
    p = cdfCreateParam(cdf ?name "fingers_per_plate" ?prompt "Fingers Per Plate" ?type "int" ?defValue 12 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 400
    p = cdfCreateParam(cdf ?name "finger_gap" ?prompt "Finger Edge/Tip Gap" ?type "float" ?defValue 0.05 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.05
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "finger_width" ?prompt "Finger Width" ?type "float" ?defValue 0.05 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.05
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "finger_length" ?prompt "Finger Length" ?type "float" ?defValue 1.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 1.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "plate_height" ?prompt "Plate Height / Square Pin Side" ?type "float" ?defValue 0.25 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.05
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "start_metal" ?prompt "Start Metal (1=M1 ... 7=M7)" ?type "int" ?defValue 1 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 7
    p = cdfCreateParam(cdf ?name "stop_metal" ?prompt "Stop Metal (1=M1 ... 7=M7)" ?type "int" ?defValue 3 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 7
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallStackedMom(libName)
  let((lib cellName)
    cellName = "RFP_StackedMom_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (fingers_per_plate int 12)
        (finger_gap float 0.05)
        (finger_width float 0.05)
        (finger_length float 1.0)
        (plate_height float 0.25)
        (start_metal int 1)
        (stop_metal int 3)
      )
      prog(()
        unless(isCallable('RfpStackedMomV1ParamSnap)
          procedure(RfpStackedMomV1ParamSnap(value)
            pcRound(value * 100.0) / 100.0
          )
        )
        unless(isCallable('RfpStackedMomV1GeomSnap)
          procedure(RfpStackedMomV1GeomSnap(value)
            pcRound(value * 200.0) / 200.0
          )
        )
        unless(isCallable('RfpStackedMomV1ClampParam)
          procedure(RfpStackedMomV1ClampParam(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpStackedMomV1ParamSnap(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpStackedMomV1ClampInt)
          procedure(RfpStackedMomV1ClampInt(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              max(minVal min(maxVal fix(v)))
            )
          )
        )
        unless(isCallable('RfpStackedMomV1CreateRect)
          procedure(RfpStackedMomV1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpStackedMomV1GeomSnap(min(x0 x1)) RfpStackedMomV1GeomSnap(min(y0 y1)))
                   list(RfpStackedMomV1GeomSnap(max(x0 x1)) RfpStackedMomV1GeomSnap(max(y0 y1)))))
          )
        )
        unless(isCallable('RfpStackedMomV1GetNet)
          procedure(RfpStackedMomV1GetNet(cv netName)
            let((net)
              net = nil
              foreach(existingNet cv~>nets
                when(equal(existingNet~>name netName) net = existingNet))
              unless(net net = dbCreateNet(cv netName))
              net
            )
          )
        )
        unless(isCallable('RfpStackedMomV1EnsureTerm)
          procedure(RfpStackedMomV1EnsureTerm(cv termName)
            let((net term)
              net = RfpStackedMomV1GetNet(cv termName)
              term = nil
              foreach(existingTerm cv~>terminals
                when(equal(existingTerm~>name termName) term = existingTerm))
              unless(term term = dbCreateTerm(net termName "inputOutput"))
              list(net term)
            )
          )
        )
        unless(isCallable('RfpStackedMomV1NetRect)
          procedure(RfpStackedMomV1NetRect(cv lpp x0 y0 x1 y1 net)
            let((fig)
              fig = RfpStackedMomV1CreateRect(cv lpp x0 y0 x1 y1)
              when(fig && net errset(fig~>net = net t))
              fig
            )
          )
        )
        unless(isCallable('RfpStackedMomV1CreatePin)
          procedure(RfpStackedMomV1CreatePin(cv layer x0 y0 x1 y1 net)
            let((fig pinObj)
              fig = RfpStackedMomV1NetRect(cv list(layer "pin") x0 y0 x1 y1 net)
              pinObj = dbCreatePin(net fig)
              list(fig pinObj)
            )
          )
        )
        unless(isCallable('RfpStackedMomV1Contact)
          procedure(RfpStackedMomV1Contact(cv key x y width height net)
            let((name vd via box)
              name=case(key
                ("M1_M2" "RFP_MAP_M1_M2")
                ("M2_M3" "RFP_MAP_M2_M3")
                ("M3_M4" "RFP_MAP_M3_M4")
                ("M4_M5" "RFP_MAP_M4_M5")
                ("M5_M6" "RFP_MAP_M5_M6")
                ("M6_M7" "RFP_MAP_M6_M7")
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
        let((n gap width fingerLen requestedPlateH actualPlateH startM stopM
              totalFingers pitch plateLen halfPlate bottomPlateTop topPlateBottom topPlateTop
              minusFingerTop plusFingerBottom plusInfo minusInfo plusNet minusNet
              metalIndex layer i fingerX0 fingerX1 pinHalf plusPinY minusPinY
              lowerM viaDefName)
          n = RfpStackedMomV1ClampInt(fingers_per_plate 12 1 400)
          gap = RfpStackedMomV1ClampParam(finger_gap 0.05 0.05 400.0)
          width = RfpStackedMomV1ClampParam(finger_width 0.05 0.05 400.0)
          fingerLen = RfpStackedMomV1ClampParam(finger_length 1.0 1.0 400.0)
          requestedPlateH = RfpStackedMomV1ClampParam(plate_height 0.25 0.05 400.0)
          startM = RfpStackedMomV1ClampInt(start_metal 1 1 7)
          stopM = RfpStackedMomV1ClampInt(stop_metal 3 1 7)
          when(stopM < startM stopM = startM)
          actualPlateH = RfpStackedMomV1ParamSnap(
            if(startM < stopM then max(0.25 requestedPlateH) else requestedPlateH))

          totalFingers = 2 * n
          pitch = RfpStackedMomV1GeomSnap(width + gap)
          plateLen = RfpStackedMomV1GeomSnap(totalFingers * width + (totalFingers - 1) * gap)
          halfPlate = RfpStackedMomV1GeomSnap(plateLen / 2.0)
          bottomPlateTop = actualPlateH
          minusFingerTop = RfpStackedMomV1GeomSnap(actualPlateH + fingerLen)
          topPlateBottom = RfpStackedMomV1GeomSnap(actualPlateH + fingerLen + gap)
          topPlateTop = RfpStackedMomV1GeomSnap(topPlateBottom + actualPlateH)
          plusFingerBottom = RfpStackedMomV1GeomSnap(topPlateBottom - fingerLen)
          plusInfo = RfpStackedMomV1EnsureTerm(pcCellView "PLUS")
          minusInfo = RfpStackedMomV1EnsureTerm(pcCellView "MINUS")
          plusNet = car(plusInfo)
          minusNet = car(minusInfo)

          for(metalIndex startM stopM
            layer = sprintf(nil "M%d" metalIndex)
            for(i 0 (totalFingers - 1)
              fingerX0 = RfpStackedMomV1GeomSnap(0.0 - halfPlate + i * pitch)
              fingerX1 = RfpStackedMomV1GeomSnap(fingerX0 + width)
              if(mod(i 2) == 0 then
                RfpStackedMomV1NetRect(pcCellView list(layer "drawing")
                  fingerX0 actualPlateH fingerX1 minusFingerTop minusNet)
              else
                RfpStackedMomV1NetRect(pcCellView list(layer "drawing")
                  fingerX0 plusFingerBottom fingerX1 topPlateBottom plusNet))
            )
            RfpStackedMomV1NetRect(pcCellView list(layer "drawing")
              (0.0 - halfPlate) 0.0 halfPlate actualPlateH minusNet)
            RfpStackedMomV1NetRect(pcCellView list(layer "drawing")
              (0.0 - halfPlate) topPlateBottom halfPlate topPlateTop plusNet)

            pinHalf = RfpStackedMomV1GeomSnap(actualPlateH / 2.0)
            minusPinY = RfpStackedMomV1GeomSnap(actualPlateH / 2.0)
            plusPinY = RfpStackedMomV1GeomSnap(topPlateBottom + actualPlateH / 2.0)
            RfpStackedMomV1CreatePin(pcCellView layer
              (0.0 - pinHalf) (minusPinY - pinHalf) pinHalf (minusPinY + pinHalf) minusNet)
            RfpStackedMomV1CreatePin(pcCellView layer
              (0.0 - pinHalf) (plusPinY - pinHalf) pinHalf (plusPinY + pinHalf) plusNet)
          )

          when(stopM > startM
            for(lowerM startM (stopM - 1)
              viaDefName = sprintf(nil "M%d_M%d" lowerM (lowerM + 1))
              RfpStackedMomV1Contact(pcCellView viaDefName 0.0
                (actualPlateH / 2.0) plateLen actualPlateH minusNet)
              RfpStackedMomV1Contact(pcCellView viaDefName 0.0
                (topPlateBottom + actualPlateH / 2.0) plateLen actualPlateH plusNet)
            )
          )
        )
      )
    )
    RfpStackedMomV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
