; SPDX-License-Identifier: MIT
; Single-ended Lange coupler with interleaved fingers and crossover bridges.
; rfpInstallLangeCoupler("YourScratchLib") creates RFP_LangeCoupler_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

procedure(RfpLangeCouplerV1Callback()
  "{let((fineGrid lengthGrid)
      fineGrid=200.0
      lengthGrid=100.0
      cdfgData->LineWidth->value=max(2.0 min(12.0 cdfgData->LineWidth->value))
      cdfgData->LineGap->value=max(1.5 min(12.0 cdfgData->LineGap->value))
      cdfgData->LineLength->value=max(30.0 min(500.0 cdfgData->LineLength->value))
      cdfgData->FingerCount->value=max(2 min(5 fix(cdfgData->FingerCount->value+0.5)))
      cdfgData->GroundWidth->value=max(12.0 min(24.0 cdfgData->GroundWidth->value))
      cdfgData->GroundGap->value=max(12.0 min(24.0 cdfgData->GroundGap->value))
      cdfgData->LineWidth->value=pcRound(cdfgData->LineWidth->value*fineGrid)/fineGrid
      cdfgData->LineGap->value=pcRound(cdfgData->LineGap->value*fineGrid)/fineGrid
      cdfgData->LineLength->value=pcRound(cdfgData->LineLength->value*lengthGrid)/lengthGrid
      cdfgData->GroundWidth->value=pcRound(cdfgData->GroundWidth->value*fineGrid)/fineGrid
      cdfgData->GroundGap->value=pcRound(cdfgData->GroundGap->value*fineGrid)/fineGrid
    }"
)

procedure(RfpLangeCouplerV1CreateCdf(libName cellName)
  let((cell cdf old cb p)
    cell=ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s for CDF creation\n" libName cellName))
    cdf=cdfGetBaseCellCDF(cell)
    unless(cdf cdf=cdfCreateBaseCellCDF(cell))
    foreach(name list("LineWidth" "LineGap" "LineLength" "FingerCount"
                      "GroundWidth" "GroundGap" "GroundLayer"
                      "CrossoverWidth" "PinSize")
      old=cdfFindParamByName(cdf name)
      when(old cdfDeleteParam(old)))
    cb=RfpLangeCouplerV1Callback()
    p=cdfCreateParam(cdf ?name "LineWidth" ?prompt "Coupled Line Width"
      ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "LineGap" ?prompt "Adjacent Line Gap"
      ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.5 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "LineLength" ?prompt "Coupled Line Length"
      ?type "float" ?defValue 250.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=30.0 p~>maxValue=500.0
    p=cdfCreateParam(cdf ?name "FingerCount"
      ?prompt "Fingers Per Coupled Conductor" ?type "int" ?defValue 2
      ?callback cb)
    p~>minValue=2 p~>maxValue=5
    p=cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Ring Width"
      ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=12.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "GroundGap"
      ?prompt "Ground Ring Gap From Signal Union" ?type "float"
      ?defValue 24.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=12.0 p~>maxValue=24.0
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallLangeCoupler(libName)
  let((lib cellName)
    cellName = "RFP_LangeCoupler_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(
      list(lib cellName "layout" "maskLayout")
      (
        (LineWidth float 4.0)
        (LineGap float 2.0)
        (LineLength float 250.0)
        (FingerCount int 2)
        (GroundWidth float 12.0)
        (GroundGap float 24.0)
      )
      prog(()
        unless(isCallable('RfpLangeCouplerV1SnapFine)
          procedure(RfpLangeCouplerV1SnapFine(v) pcRound(v*200.0)/200.0))
        unless(isCallable('RfpLangeCouplerV1SnapLength)
          procedure(RfpLangeCouplerV1SnapLength(v) pcRound(v*100.0)/100.0))
        unless(isCallable('RfpLangeCouplerV1ClampFine)
          procedure(RfpLangeCouplerV1ClampFine(v d lo hi)
            unless(numberp(v) v=d)
            RfpLangeCouplerV1SnapFine(max(lo min(hi v)))))
        unless(isCallable('RfpLangeCouplerV1ClampLength)
          procedure(RfpLangeCouplerV1ClampLength(v d lo hi)
            unless(numberp(v) v=d)
            RfpLangeCouplerV1SnapLength(max(lo min(hi v)))))
        unless(isCallable('RfpLangeCouplerV1ClampFinger)
          procedure(RfpLangeCouplerV1ClampFinger(v)
            unless(numberp(v) v=2)
            max(2 min(5 fix(v+0.5)))))
        unless(isCallable('RfpLangeCouplerV1Require)
          procedure(RfpLangeCouplerV1Require(ok msg)
            unless(ok error("Invalid parameter: %s\n" msg))))
        unless(isCallable('RfpLangeCouplerV1Rect)
          procedure(RfpLangeCouplerV1Rect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp list(
              list(RfpLangeCouplerV1SnapFine(min(x0 x1))
                   RfpLangeCouplerV1SnapFine(min(y0 y1)))
              list(RfpLangeCouplerV1SnapFine(max(x0 x1))
                   RfpLangeCouplerV1SnapFine(max(y0 y1)))))))
        unless(isCallable('RfpLangeCouplerV1NewPin)
          procedure(RfpLangeCouplerV1NewPin(cv name layer x0 y0 x1 y1)
            let((net term fig pin)
              net=dbCreateNet(cv name)
              unless(net error("Could not create net %s\n" name))
              term=dbCreateTerm(net name "inputOutput")
              unless(term error("Could not create terminal %s\n" name))
              fig=RfpLangeCouplerV1Rect(cv list(layer "pin") x0 y0 x1 y1)
              unless(fig error("Could not create pin figure %s\n" name))
              pin=dbCreatePin(net fig name)
              unless(pin error("Could not create pin %s\n" name))
              errset(fig~>net=net t)
              pin)))
        unless(isCallable('RfpLangeCouplerV1Contact)
          procedure(RfpLangeCouplerV1Contact(cv key x y width height net)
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
        unless(isCallable('RfpLangeCouplerV1BridgeContact)
          procedure(RfpLangeCouplerV1BridgeContact(cv key x0 y0 x1 y1)
            RfpLangeCouplerV1Contact(cv key (x0+x1)/2.0 (y0+y1)/2.0 abs(x1-x0) abs(y1-y0) nil)))
        unless(isCallable('RfpLangeCouplerV1Landing)
          procedure(RfpLangeCouplerV1Landing(cv useAp x0 y0 x1 y1)
            RfpLangeCouplerV1BridgeContact(cv "M8_M9" x0 y0 x1 y1)
            when(useAp
              RfpLangeCouplerV1BridgeContact(cv "M9_AP" x0 y0 x1 y1))))

        let((w gap lineLength n gWidth gGap crossW pinSize pitch lead mid useAp
              signalH cy0 cy1 cyOddTop cyEvenTop crossBottom crossTop
              signalBottom signalTop oddBridgeBottom oddBridgeTop
              giL giR giB giT goL goR goB goT
              groundPinY i x0 x1 y0 y1 cy)
          w=RfpLangeCouplerV1ClampFine(LineWidth 4.0 2.0 12.0)
          gap=RfpLangeCouplerV1ClampFine(LineGap 2.0 1.5 12.0)
          lineLength=RfpLangeCouplerV1ClampLength(LineLength 250.0 30.0 500.0)
          n=RfpLangeCouplerV1ClampFinger(FingerCount)
          gWidth=RfpLangeCouplerV1ClampFine(GroundWidth 12.0 12.0 24.0)
          gGap=RfpLangeCouplerV1ClampFine(GroundGap 24.0 12.0 24.0)
          crossW=4.0 pinSize=2.0
          pitch=RfpLangeCouplerV1SnapFine(w+gap)
          lead=RfpLangeCouplerV1SnapFine(w+2.0)
          mid=RfpLangeCouplerV1SnapFine(lineLength/2.0)
          useAp=(w>=4.0)
          signalH=RfpLangeCouplerV1SnapFine(2.0*n*pitch+w)
          cy0=RfpLangeCouplerV1SnapFine(w/2.0)
          cy1=RfpLangeCouplerV1SnapFine(pitch+w/2.0)
          cyOddTop=RfpLangeCouplerV1SnapFine((2.0*n-1.0)*pitch+w/2.0)
          cyEvenTop=RfpLangeCouplerV1SnapFine(2.0*n*pitch+w/2.0)
          crossBottom=RfpLangeCouplerV1SnapFine(cy0-crossW/2.0)
          crossTop=RfpLangeCouplerV1SnapFine(cyEvenTop+crossW/2.0)
          signalBottom=min(0.0 crossBottom)
          signalTop=max(signalH crossTop)
          oddBridgeBottom=min(pitch
            RfpLangeCouplerV1SnapFine(cy1-crossW/2.0))
          oddBridgeTop=max(
            RfpLangeCouplerV1SnapFine((2.0*n-1.0)*pitch+w)
            RfpLangeCouplerV1SnapFine(cyOddTop+crossW/2.0))
          giL=RfpLangeCouplerV1SnapFine(-lead-gGap)
          giR=RfpLangeCouplerV1SnapFine(lineLength+lead+gGap)
          giB=RfpLangeCouplerV1SnapFine(signalBottom-gGap)
          giT=RfpLangeCouplerV1SnapFine(signalTop+gGap)
          goL=RfpLangeCouplerV1SnapFine(giL-gWidth)
          goR=RfpLangeCouplerV1SnapFine(giR+gWidth)
          goB=RfpLangeCouplerV1SnapFine(giB-gWidth)
          goT=RfpLangeCouplerV1SnapFine(giT+gWidth)

          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing") goL goB giL goT)
          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing") giR goB goR goT)
          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing") giL goB giR giB)
          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing") giL giT giR goT)


          for(i 1 (2*n-1)
            when(mod(i 2)==1
              y0=RfpLangeCouplerV1SnapFine(i*pitch)
              y1=RfpLangeCouplerV1SnapFine(y0+w)
              x0=if(i==(2*n-1) then -lead else 0.0)
              x1=if(i==1 then lineLength+lead else lineLength)
              RfpLangeCouplerV1Rect(
                pcCellView list("M9" "drawing") x0 y0 x1 y1)))


          for(i 2 (2*n-2)
            when(mod(i 2)==0
              y0=RfpLangeCouplerV1SnapFine(i*pitch)
              RfpLangeCouplerV1Rect(pcCellView list("M9" "drawing")
                -lead y0 lineLength+lead y0+w)))
          RfpLangeCouplerV1Rect(pcCellView list("M9" "drawing")
            -lead 0.0 mid+crossW/2.0 w)
          y0=RfpLangeCouplerV1SnapFine(2.0*n*pitch)
          RfpLangeCouplerV1Rect(pcCellView list("M9" "drawing")
            mid-crossW/2.0 y0 lineLength+lead signalH)


          RfpLangeCouplerV1Rect(pcCellView list("M9" "drawing")
            -lead 0.0 -2.0 ((2.0*n-2.0)*pitch+w))
          RfpLangeCouplerV1Rect(pcCellView list("M9" "drawing")
            lineLength+2.0 (2.0*pitch) lineLength+lead signalH)


          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing")
            0.0 oddBridgeBottom crossW oddBridgeTop)
          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing")
            lineLength-crossW oddBridgeBottom lineLength oddBridgeTop)
          RfpLangeCouplerV1Rect(pcCellView list("M8" "drawing")
            mid-crossW/2.0 signalBottom mid+crossW/2.0 signalTop)
          when(useAp
            RfpLangeCouplerV1Rect(pcCellView list("AP" "drawing")
              0.0 oddBridgeBottom crossW oddBridgeTop)
            RfpLangeCouplerV1Rect(pcCellView list("AP" "drawing")
              lineLength-crossW oddBridgeBottom lineLength oddBridgeTop)
            RfpLangeCouplerV1Rect(pcCellView list("AP" "drawing")
              mid-crossW/2.0 signalBottom mid+crossW/2.0 signalTop))


          for(i 1 (2*n-1)
            when(mod(i 2)==1
              y0=RfpLangeCouplerV1SnapFine(i*pitch)
              y1=RfpLangeCouplerV1SnapFine(y0+w)
              RfpLangeCouplerV1Landing(pcCellView useAp 0.0 y0 crossW y1)
              RfpLangeCouplerV1Landing(
                pcCellView useAp lineLength-crossW y0 lineLength y1)))
          for(i 0 (2*n)
            when(mod(i 2)==0
              y0=RfpLangeCouplerV1SnapFine(i*pitch)
              y1=RfpLangeCouplerV1SnapFine(y0+w)
              RfpLangeCouplerV1Landing(pcCellView useAp
                mid-crossW/2.0 y0 mid+crossW/2.0 y1)))

          RfpLangeCouplerV1NewPin(pcCellView "P1" "M9"
            -lead cyOddTop-pinSize/2.0 -lead+pinSize cyOddTop+pinSize/2.0)
          RfpLangeCouplerV1NewPin(pcCellView "P3" "M9"
            -lead cy1-pinSize/2.0 -lead+pinSize cy1+pinSize/2.0)
          RfpLangeCouplerV1NewPin(pcCellView "P2" "M9"
            lineLength+lead-pinSize cyOddTop-pinSize/2.0
            lineLength+lead cyOddTop+pinSize/2.0)
          RfpLangeCouplerV1NewPin(pcCellView "P4" "M9"
            lineLength+lead-pinSize cy1-pinSize/2.0
            lineLength+lead cy1+pinSize/2.0)
          groundPinY=RfpLangeCouplerV1SnapFine((signalBottom+signalTop)/2.0)
          RfpLangeCouplerV1NewPin(pcCellView "AVSSL" "M8"
            goL groundPinY-pinSize/2.0 goL+pinSize groundPinY+pinSize/2.0)
          RfpLangeCouplerV1NewPin(pcCellView "AVSSR" "M8"
            goR-pinSize groundPinY-pinSize/2.0 goR groundPinY+pinSize/2.0)
        )
      )
    )
    RfpLangeCouplerV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
