; SPDX-License-Identifier: MIT
; Interdigitated two-terminal capacitor. The finger count is per plate.
; Call rfpInstallMomCapacitor("YourScratchLib") to create RFP_MomCapacitor_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: M8. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpMomV1Callback()
  "{let((grid)
      grid = 100.0
      cdfgData->fingers_per_plate->value = max(1 min(400 fix(cdfgData->fingers_per_plate->value)))
      cdfgData->finger_gap->value = max(0.4 min(400.0 cdfgData->finger_gap->value))
      cdfgData->finger_width->value = max(0.4 min(400.0 cdfgData->finger_width->value))
      cdfgData->finger_length->value = max(2.0 min(400.0 cdfgData->finger_length->value))
      cdfgData->plate_height->value = max(0.4 min(400.0 cdfgData->plate_height->value))

      cdfgData->finger_gap->value = pcRound(cdfgData->finger_gap->value * grid) / grid
      cdfgData->finger_width->value = pcRound(cdfgData->finger_width->value * grid) / grid
      cdfgData->finger_length->value = pcRound(cdfgData->finger_length->value * grid) / grid
      cdfgData->plate_height->value = pcRound(cdfgData->plate_height->value * grid) / grid
    }"
)

procedure(RfpMomV1CreateCdf(libName cellName)
  let((cell cdf cb old p)
    cell = ddGetObj(libName cellName)
    unless(cell
      error("Missing cell %s/%s for CDF creation\n" libName cellName)
    )
    cdf = cdfGetBaseCellCDF(cell)
    unless(cdf
      cdf = cdfCreateBaseCellCDF(cell)
    )
    foreach(paramName list("fingers_per_plate" "finger_gap" "finger_width" "finger_length" "plate_height")
      old = cdfFindParamByName(cdf paramName)
      when(old
        cdfDeleteParam(old)
      )
    )
    cb = RfpMomV1Callback()

    p = cdfCreateParam(cdf ?name "fingers_per_plate" ?prompt "Fingers Per Plate" ?type "int" ?defValue 5 ?callback cb)
    p~>minValue = 1
    p~>maxValue = 400
    p = cdfCreateParam(cdf ?name "finger_gap" ?prompt "Finger Edge Gap" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "finger_width" ?prompt "Finger Width" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "finger_length" ?prompt "Finger Length" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue = 2.0
    p~>maxValue = 400.0
    p = cdfCreateParam(cdf ?name "plate_height" ?prompt "Plate Height" ?type "float" ?defValue 0.4 ?units "lengthMetric" ?callback cb)
    p~>minValue = 0.4
    p~>maxValue = 400.0
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallMomCapacitor(libName)
  RfpMomV1Install(libName "RFP_MomCapacitor_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallMom(libName)
  RfpMomV1Install(libName "RFP_Mom_v1")
)

procedure(RfpMomV1Install(libName cellName)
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
        (fingers_per_plate int 5)
        (finger_gap float 0.4)
        (finger_width float 0.4)
        (finger_length float 2.0)
        (plate_height float 0.4)
      )
      prog(()
        unless(isCallable('RfpMomV1ParamSnap)
          procedure(RfpMomV1ParamSnap(value)
            pcRound(value * 100.0) / 100.0
          )
        )

        unless(isCallable('RfpMomV1GeomSnap)
          procedure(RfpMomV1GeomSnap(value)
            pcRound(value * 200.0) / 200.0
          )
        )

        unless(isCallable('RfpMomV1ClampParam)
          procedure(RfpMomV1ClampParam(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              RfpMomV1ParamSnap(max(minVal min(maxVal v)))
            )
          )
        )

        unless(isCallable('RfpMomV1ClampInt)
          procedure(RfpMomV1ClampInt(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              max(minVal min(maxVal fix(v)))
            )
          )
        )

        unless(isCallable('RfpMomV1CreateRect)
          procedure(RfpMomV1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp
              list(list(RfpMomV1GeomSnap(min(x0 x1)) RfpMomV1GeomSnap(min(y0 y1)))
                   list(RfpMomV1GeomSnap(max(x0 x1)) RfpMomV1GeomSnap(max(y0 y1)))))
          )
        )

        unless(isCallable('RfpMomV1GetOrCreateNet)
          procedure(RfpMomV1GetOrCreateNet(cv netName)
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

        unless(isCallable('RfpMomV1CreateNetRect)
          procedure(RfpMomV1CreateNetRect(cv lpp x0 y0 x1 y1 netName)
            let((fig net)
              fig = RfpMomV1CreateRect(cv lpp x0 y0 x1 y1)
              when(netName
                net = RfpMomV1GetOrCreateNet(cv netName)
                when(fig && net
                  errset(fig~>net = net t)
                )
              )
              fig
            )
          )
        )

        unless(isCallable('RfpMomV1CreatePin)
          procedure(RfpMomV1CreatePin(cv termName x0 y0 x1 y1)
            let((net term fig pinObj)
              net = RfpMomV1GetOrCreateNet(cv termName)
              unless(net
                error("Could not create/find net %s\n" termName)
              )
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpMomV1CreateRect(cv list("M8" "pin") x0 y0 x1 y1)
              pinObj = dbCreatePin(net fig termName)
              when(fig && net
                errset(fig~>net = net t)
              )
              list(net term fig pinObj)
            )
          )
        )

        let((n gap width fingerLen plateH totalFingers plateLen halfPlate pitch pinSize
              bottomPlateBottom bottomPlateTop topPlateBottom topPlateTop
              p1FingerBottom p1FingerTop p2FingerBottom p2FingerTop
              pinX0 pinX1 p1PinY0 p1PinY1 p2PinY0 p2PinY1 i fingerX0 fingerX1 netName)
          n = RfpMomV1ClampInt(fingers_per_plate 5 1 400)
          gap = RfpMomV1ClampParam(finger_gap 0.4 0.4 400.0)
          width = RfpMomV1ClampParam(finger_width 0.4 0.4 400.0)
          fingerLen = RfpMomV1ClampParam(finger_length 2.0 2.0 400.0)
          plateH = RfpMomV1ClampParam(plate_height 0.4 0.4 400.0)

          totalFingers = 2 * n
          pitch = RfpMomV1GeomSnap(width + gap)
          ; The count is per plate, so total fingers are always 2*n.
          ; Plate length is exactly totalFingers*width + (totalFingers-1)*gap.
          plateLen = RfpMomV1GeomSnap(totalFingers * width + (totalFingers - 1) * gap)
          halfPlate = RfpMomV1GeomSnap(plateLen / 2.0)
          pinSize = 0.4

          bottomPlateBottom = 0.0
          bottomPlateTop = plateH
          p2FingerBottom = bottomPlateTop
          p2FingerTop = RfpMomV1GeomSnap(bottomPlateTop + fingerLen)

          topPlateBottom = RfpMomV1GeomSnap(plateH + fingerLen + gap)
          topPlateTop = RfpMomV1GeomSnap(topPlateBottom + plateH)
          p1FingerBottom = RfpMomV1GeomSnap(topPlateBottom - fingerLen)
          p1FingerTop = topPlateBottom

          ; P2 owns even x positions from the bottom plate;
          ; P1 owns odd x positions from the top plate.
          for(i 0 (totalFingers - 1)
            fingerX0 = RfpMomV1GeomSnap(0.0 - halfPlate + i * pitch)
            fingerX1 = RfpMomV1GeomSnap(fingerX0 + width)
            if(mod(i 2) == 0 then
              netName = "P2"
              RfpMomV1CreateNetRect(pcCellView list("M8" "drawing")
                fingerX0 p2FingerBottom fingerX1 p2FingerTop netName)
            else
              netName = "P1"
              RfpMomV1CreateNetRect(pcCellView list("M8" "drawing")
                fingerX0 p1FingerBottom fingerX1 p1FingerTop netName)
            )
          )

          RfpMomV1CreateNetRect(pcCellView list("M8" "drawing")
            (0.0 - halfPlate) bottomPlateBottom halfPlate bottomPlateTop "P2")
          RfpMomV1CreateNetRect(pcCellView list("M8" "drawing")
            (0.0 - halfPlate) topPlateBottom halfPlate topPlateTop "P1")

          pinX0 = RfpMomV1GeomSnap(0.0 - pinSize / 2.0)
          pinX1 = RfpMomV1GeomSnap(pinSize / 2.0)
          p2PinY0 = RfpMomV1GeomSnap(bottomPlateBottom + (plateH - pinSize) / 2.0)
          p2PinY1 = RfpMomV1GeomSnap(p2PinY0 + pinSize)
          p1PinY0 = RfpMomV1GeomSnap(topPlateBottom + (plateH - pinSize) / 2.0)
          p1PinY1 = RfpMomV1GeomSnap(p1PinY0 + pinSize)

          ; A drawing underlay sits beneath each pin figure.
          RfpMomV1CreateNetRect(pcCellView list("M8" "drawing") pinX0 p1PinY0 pinX1 p1PinY1 "P1")
          RfpMomV1CreateNetRect(pcCellView list("M8" "drawing") pinX0 p2PinY0 pinX1 p2PinY1 "P2")
          RfpMomV1CreatePin(pcCellView "P1" pinX0 p1PinY0 pinX1 p1PinY1)
          RfpMomV1CreatePin(pcCellView "P2" pinX0 p2PinY0 pinX1 p2PinY1)
        )
      )
    )
    RfpMomV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
