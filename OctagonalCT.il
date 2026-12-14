; SPDX-License-Identifier: MIT
; Octagonal inductor with a center tap and crossovers between winding layers.
; rfpInstallOctagonalCT("YourScratchLib") creates RFP_OctagonalCT_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

unless(isCallable('RfpOctagonalCTV1Callback)
  procedure(RfpOctagonalCTV1Callback()
    "{let((grid)
        grid = 200.0
        cdfgData->w->value = max(3.0 min(20.0 cdfgData->w->value))
        cdfgData->rad->value = max(10.0 min(200.0 cdfgData->rad->value))
        cdfgData->spacing->value = max(1.0 min(20.0 cdfgData->spacing->value))
        cdfgData->ctapw->value = max(0.5 min(2.0 cdfgData->ctapw->value))
        cdfgData->pinSize->value = max(1.0 min(10.0 cdfgData->pinSize->value))
        cdfgData->nr->value = max(1 min(5 fix(cdfgData->nr->value)))
        when(zerop(mod(cdfgData->nr->value 2))
          cdfgData->nr->value = cdfgData->nr->value - 1
        )
        when(cdfgData->nr->value < 1
          cdfgData->nr->value = 1
        )
        cdfgData->w->value = pcRound(cdfgData->w->value * grid) / grid
        cdfgData->rad->value = pcRound(cdfgData->rad->value * grid) / grid
        cdfgData->spacing->value = pcRound(cdfgData->spacing->value * grid) / grid
        cdfgData->ctapw->value = pcRound(cdfgData->ctapw->value * grid) / grid
        cdfgData->pinSize->value = pcRound(cdfgData->pinSize->value * grid) / grid
      }"
  )
)

unless(isCallable('RfpOctagonalCTV1CreateCdf)
  procedure(RfpOctagonalCTV1CreateCdf(libName cellName)
    let((cell cdf cb p old)
      cell = ddGetObj(libName cellName)
      unless(cell
        error("Missing cell %s/%s for CDF creation\n" libName cellName)
      )
      cdf = cdfGetBaseCellCDF(cell)
      unless(cdf
        cdf = cdfCreateBaseCellCDF(cell)
      )
      foreach(paramName list("w" "nr" "rad" "spacing" "ctapw" "pinSize")
        old = cdfFindParamByName(cdf paramName)
        when(old cdfDeleteParam(old))
      )
      cb = RfpOctagonalCTV1Callback()

      p = cdfCreateParam(cdf ?name "w" ?prompt "Coil Width(M)" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb)
      p~>minValue = 3.0
      p~>maxValue = 20.0
      p = cdfCreateParam(cdf ?name "nr" ?prompt "Number Of Turns" ?type "int" ?defValue 3 ?callback cb)
      p~>minValue = 1
      p~>maxValue = 5
      p = cdfCreateParam(cdf ?name "rad" ?prompt "Inner Radius(M)" ?type "float" ?defValue 20.0 ?units "lengthMetric" ?callback cb)
      p~>minValue = 10.0
      p~>maxValue = 200.0
      p = cdfCreateParam(cdf ?name "spacing" ?prompt "Coil Space(M)" ?type "float" ?defValue 3.0 ?units "lengthMetric" ?callback cb)
      p~>minValue = 1.0
      p~>maxValue = 20.0
      p = cdfCreateParam(cdf ?name "ctapw" ?prompt "Center Tap Width Ratio" ?type "float" ?defValue 1.0 ?callback cb)
      p~>minValue = 0.5
      p~>maxValue = 2.0
      p = cdfCreateParam(cdf ?name "pinSize" ?prompt "Pin Size(M)" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
      p~>minValue = 1.0
      p~>maxValue = 10.0

      cdfSaveCDF(cdf)
    )
  )
)

procedure(rfpInstallOctagonalCT(libName)
  let((lib cellName)
    cellName = "RFP_OctagonalCT_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (w float 6.0)
        (nr int 3)
        (rad float 20.0)
        (spacing float 3.0)
        (ctapw float 1.0)
        (pinSize float 2.0)
      )
      prog(()
        unless(isCallable('RfpOctagonalCTV1ClampRound)
          procedure(RfpOctagonalCTV1ClampRound(value default minVal maxVal grid)
            let((v)
              v = value
              unless(numberp(v) v = default)
              pcRound(max(minVal min(maxVal v)) * grid) / grid
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1ClampOddInt)
          procedure(RfpOctagonalCTV1ClampOddInt(value default minVal maxVal)
            let((v)
              v = value
              unless(numberp(v) v = default)
              v = max(minVal min(maxVal fix(v)))
              when(zerop(mod(v 2))
                v = v - 1
              )
              max(minVal v)
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1CreateRect)
          procedure(RfpOctagonalCTV1CreateRect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp list(list(min(x0 x1) min(y0 y1)) list(max(x0 x1) max(y0 y1))))
          )
        )

        unless(isCallable('RfpOctagonalCTV1CreatePath)
          procedure(RfpOctagonalCTV1CreatePath(cv lpp pts width)
            dbCreatePath(cv lpp pts width)
          )
        )

        unless(isCallable('RfpOctagonalCTV1CreatePad)
          procedure(RfpOctagonalCTV1CreatePad(cv lpp x y size)
            let((half)
              half = size / 2.0
              RfpOctagonalCTV1CreateRect(cv lpp (x - half) (y - half) (x + half) (y + half))
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1CreatePin)
          procedure(RfpOctagonalCTV1CreatePin(cv termName layer x y size)
            let((net term fig half)
              half = size / 2.0
              net = dbCreateNet(cv termName)
              term = dbCreateTerm(net termName "inputOutput")
              fig = RfpOctagonalCTV1CreateRect(cv list(layer "pin")
                (x - half) (y - half) (x + half) (y + half))
              dbCreatePin(net fig termName)
              list(net term fig)
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1Contact)
          procedure(RfpOctagonalCTV1Contact(cv key x y width height net)
            let((name vd via box)
              name=case(key
                ("M8_M9" "RFP_MAP_M8_M9")
                ("M9_AP" "RFP_MAP_M9_AP")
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
        unless(isCallable('RfpOctagonalCTV1CreateM9M8ViaStack)
          procedure(RfpOctagonalCTV1CreateM9M8ViaStack(cv x y lineW)
            let((padSize)
              padSize = lineW
              RfpOctagonalCTV1CreatePad(cv list("M9" "drawing") x y padSize)
              RfpOctagonalCTV1CreatePad(cv list("M8" "drawing") x y padSize)
              RfpOctagonalCTV1Contact(cv "M8_M9" x y lineW lineW nil)
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1CreateAPM9ViaStack)
          procedure(RfpOctagonalCTV1CreateAPM9ViaStack(cv x y lineW)
            let((padSize)
              padSize = lineW
              RfpOctagonalCTV1CreatePad(cv list("M9" "drawing") x y padSize)
              RfpOctagonalCTV1CreatePad(cv list("AP" "drawing") x y padSize)
              RfpOctagonalCTV1Contact(cv "M9_AP" x y lineW lineW nil)
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1HalfPoints)
          procedure(RfpOctagonalCTV1HalfPoints(side radius topToBottom gapHalf)
            let((c pts s)
              c = radius * 0.41421356237
              s = if(equal(side "L") then -1.0 else 1.0)
              pts = list(
                list((s * gapHalf) radius)
                list((s * c) radius)
                list((s * radius) c)
                list((s * radius) (0.0 - c))
                list((s * c) (0.0 - radius))
                list((s * gapHalf) (0.0 - radius))
              )
              if(topToBottom then pts else reverse(pts))
            )
          )
        )

        unless(isCallable('RfpOctagonalCTV1FirstPoint)
          procedure(RfpOctagonalCTV1FirstPoint(pts)
            car(pts)
          )
        )

        unless(isCallable('RfpOctagonalCTV1LastPoint)
          procedure(RfpOctagonalCTV1LastPoint(pts)
            car(last(pts))
          )
        )

        let((grid lineW nTurns innerRad gap tapRatio pSize pitch rOuter rInner gapHalf
            topLeft topRight k r ptsL ptsR startTop prevLeft prevRight nextLeft
            nextRight leftEnd rightEnd connPts xL yL xR yR tapY apBottom tapW
            topPadSize tapPinPad firstLeft lastLeft firstRight lastRight)
          grid = 200.0
          lineW = RfpOctagonalCTV1ClampRound(w 6.0 3.0 20.0 grid)
          nTurns = RfpOctagonalCTV1ClampOddInt(nr 3 1 5)
          innerRad = RfpOctagonalCTV1ClampRound(rad 20.0 10.0 200.0 grid)
          gap = RfpOctagonalCTV1ClampRound(spacing 3.0 1.0 20.0 grid)
          tapRatio = RfpOctagonalCTV1ClampRound(ctapw 1.0 0.5 2.0 grid)
          pSize = RfpOctagonalCTV1ClampRound(pinSize 2.0 1.0 10.0 grid)
          pitch = lineW + gap
          rInner = innerRad + lineW / 2.0
          rOuter = rInner + (nTurns - 1) * pitch
          gapHalf = max(lineW / 2.0 + gap / 2.0 pSize / 2.0 + gap / 2.0)
          tapW = max(1.0 min(lineW * tapRatio lineW * 2.0))

          topLeft = list((0.0 - gapHalf) rOuter)
          topRight = list(gapHalf rOuter)
          topPadSize = max(lineW pSize)
          RfpOctagonalCTV1CreatePad(pcCellView list("M9" "drawing") car(topLeft) cadr(topLeft) topPadSize)
          RfpOctagonalCTV1CreatePad(pcCellView list("M9" "drawing") car(topRight) cadr(topRight) topPadSize)
          RfpOctagonalCTV1CreatePin(pcCellView "TOP" "M9" car(topLeft) cadr(topLeft) pSize)
          RfpOctagonalCTV1CreatePin(pcCellView "BOTTOM" "M9" car(topRight) cadr(topRight) pSize)

          startTop = t
          prevLeft = nil
          prevRight = nil
          leftEnd = nil
          rightEnd = nil
          for(k 0 (nTurns - 1)
            r = rOuter - k * pitch
            ptsL = RfpOctagonalCTV1HalfPoints("L" r startTop gapHalf)
            ptsR = RfpOctagonalCTV1HalfPoints("R" r startTop gapHalf)
            firstLeft = RfpOctagonalCTV1FirstPoint(ptsL)
            lastLeft = RfpOctagonalCTV1LastPoint(ptsL)
            firstRight = RfpOctagonalCTV1FirstPoint(ptsR)
            lastRight = RfpOctagonalCTV1LastPoint(ptsR)

            when(prevLeft
              nextLeft = firstLeft
              connPts = list(prevLeft nextLeft)
              RfpOctagonalCTV1CreatePath(pcCellView list("M8" "drawing") connPts lineW)
              RfpOctagonalCTV1CreateM9M8ViaStack(pcCellView car(prevLeft) cadr(prevLeft) lineW)
              RfpOctagonalCTV1CreateM9M8ViaStack(pcCellView car(nextLeft) cadr(nextLeft) lineW)
            )
            when(prevRight
              nextRight = firstRight
              connPts = list(prevRight nextRight)
              RfpOctagonalCTV1CreatePath(pcCellView list("M8" "drawing") connPts lineW)
              RfpOctagonalCTV1CreateM9M8ViaStack(pcCellView car(prevRight) cadr(prevRight) lineW)
              RfpOctagonalCTV1CreateM9M8ViaStack(pcCellView car(nextRight) cadr(nextRight) lineW)
            )

            RfpOctagonalCTV1CreatePath(pcCellView list("M9" "drawing") ptsL lineW)
            RfpOctagonalCTV1CreatePath(pcCellView list("M9" "drawing") ptsR lineW)

            RfpOctagonalCTV1CreatePad(pcCellView list("M9" "drawing") car(firstLeft) cadr(firstLeft) lineW)
            RfpOctagonalCTV1CreatePad(pcCellView list("M9" "drawing") car(lastLeft) cadr(lastLeft) lineW)
            RfpOctagonalCTV1CreatePad(pcCellView list("M9" "drawing") car(firstRight) cadr(firstRight) lineW)
            RfpOctagonalCTV1CreatePad(pcCellView list("M9" "drawing") car(lastRight) cadr(lastRight) lineW)
            prevLeft = lastLeft
            prevRight = lastRight
            leftEnd = prevLeft
            rightEnd = prevRight
            startTop = not(startTop)
          )

          xL = car(leftEnd)
          yL = cadr(leftEnd)
          xR = car(rightEnd)
          yR = cadr(rightEnd)
          tapY = (yL + yR) / 2.0
          apBottom = 0.0 - rOuter - lineW * 2.0

          RfpOctagonalCTV1CreateRect(pcCellView list("AP" "drawing")
            (0.0 - tapW / 2.0) apBottom (0.0 + tapW / 2.0) tapY)
          RfpOctagonalCTV1CreateRect(pcCellView list("AP" "drawing")
            xL (tapY - tapW / 2.0) xR (tapY + tapW / 2.0))
          RfpOctagonalCTV1CreateAPM9ViaStack(pcCellView xL yL lineW)
          RfpOctagonalCTV1CreateAPM9ViaStack(pcCellView xR yR lineW)

          tapPinPad = max(pSize tapW 3.20)
          RfpOctagonalCTV1CreatePad(pcCellView list("AP" "drawing") 0.0 apBottom tapPinPad)
          RfpOctagonalCTV1CreatePin(pcCellView "TAP" "AP" 0.0 apBottom pSize)
        )
      )
    )
    RfpOctagonalCTV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
