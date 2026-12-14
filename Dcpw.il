; SPDX-License-Identifier: MIT
; Differential coplanar line with two slots in a rectangular reference plane.
; Call rfpInstallDifferentialCPW("YourScratchLib") to create RFP_DifferentialCPW_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M1, M2, M3, M4, M5, M6, M7, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpDcpwV1Snap(value)
  pcRound(value*200.0)/200.0
)

procedure(RfpDcpwV1Clamp(value default minVal maxVal)
  let((v)
    v=value
    unless(numberp(v) v=default)
    RfpDcpwV1Snap(max(minVal min(maxVal v)))
  )
)

procedure(RfpDcpwV1SigLayer(value)
  if(member(value list("M8" "M9" "AP")) then value else "M9")
)

procedure(RfpDcpwV1GndLayer(value)
  if(member(value list("M1" "M2" "M3" "M4" "M5" "M6" "M7" "M8"))
    then value else "M8")
)

procedure(RfpDcpwV1Box(x0 y0 x1 y1)
  list(
    list(RfpDcpwV1Snap(min(x0 x1))
         RfpDcpwV1Snap(min(y0 y1)))
    list(RfpDcpwV1Snap(max(x0 x1))
         RfpDcpwV1Snap(max(y0 y1))))
)

procedure(RfpDcpwV1Pin(cv termName layer bbox)
  let((net term fig pin)
    net=dbCreateNet(cv termName)
    unless(net error("Failed to create net %s\n" termName))
    term=dbCreateTerm(net termName "inputOutput")
    unless(term error("Failed to create terminal %s\n" termName))
    fig=dbCreateRect(cv list(layer "pin") bbox)
    unless(fig error("Failed to create pin figure %s\n" termName))
    pin=dbCreatePin(net fig termName)
    unless(pin error("Failed to create pin %s\n" termName))
    errset(fig~>net=net t)
    pin
  )
)

procedure(RfpDcpwV1Callback()
  "{let((grid)
      grid=200.0
      cdfgData->L->value=max(10.0 min(1000.0 cdfgData->L->value))
      cdfgData->Wsig->value=max(2.0 min(12.0 cdfgData->Wsig->value))
      cdfgData->GapSig->value=max(1.0 min(60.0 cdfgData->GapSig->value))
      cdfgData->GroundExtension->value=max(12.0 min(24.0 cdfgData->GroundExtension->value))
      cdfgData->L->value=pcRound(cdfgData->L->value*grid)/grid
      cdfgData->Wsig->value=pcRound(cdfgData->Wsig->value*grid)/grid
      cdfgData->GapSig->value=pcRound(cdfgData->GapSig->value*grid)/grid
      cdfgData->GroundExtension->value=pcRound(cdfgData->GroundExtension->value*grid)/grid
    }"
)

procedure(RfpDcpwV1CreateCdf(libName cellName)
  let((cell cdf cb p old)
    cell=ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s for CDF creation\n" libName cellName))
    cdf=cdfGetBaseCellCDF(cell)
    unless(cdf cdf=cdfCreateBaseCellCDF(cell))
    foreach(name list("L" "Wsig" "GapSig" "GroundExtension" "SigLayer"
                      "GndLayer" "Wgnd" "GapGnd" "GroundWidth"
                      "GroundGap" "GroundLayer")
      old=cdfFindParamByName(cdf name)
      when(old cdfDeleteParam(old)))
    cb=RfpDcpwV1Callback()
    p=cdfCreateParam(cdf ?name "L" ?prompt "Signal Length"
      ?type "float" ?defValue 100.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=10.0 p~>maxValue=1000.0
    p=cdfCreateParam(cdf ?name "Wsig" ?prompt "Signal Width"
      ?type "float" ?defValue 4.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "GapSig" ?prompt "Signal To Signal Gap"
      ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=60.0
    p=cdfCreateParam(cdf ?name "GroundExtension"
      ?prompt "Ground Plane Extension Beyond Signals"
      ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=12.0 p~>maxValue=24.0
    cdfCreateParam(cdf ?name "SigLayer" ?prompt "Signal Layer"
      ?type "cyclic" ?defValue "M9" ?choices list("M8" "M9" "AP"))
    cdfCreateParam(cdf ?name "GndLayer" ?prompt "Slotted Ground Plane Layer"
      ?type "cyclic" ?defValue "M8"
      ?choices list("M1" "M2" "M3" "M4" "M5" "M6" "M7" "M8"))
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallDifferentialCPW(libName)
  RfpDcpwV1Install(libName "RFP_DifferentialCPW_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallDcpw(libName)
  RfpDcpwV1Install(libName "RFP_Dcpw_v1")
)

procedure(RfpDcpwV1Install(libName cellName)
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
        (L float 100.0)
        (Wsig float 4.0)
        (GapSig float 12.0)
        (GroundExtension float 12.0)
        (SigLayer string "M9")
        (GndLayer string "M8")
      )
      let((effL effWsig effGapSig effExtension effSigLayer effGndLayer
            pinLen pinSize ySig10 ySig11 ySig20 ySig21 planeX0 planeX1
            planeY0 planeY1 signalMidY groundPinY)
        unless(isCallable('RfpDcpwV1Snap)
          procedure(RfpDcpwV1Snap(value)
            pcRound(value*200.0)/200.0))
        unless(isCallable('RfpDcpwV1Clamp)
          procedure(RfpDcpwV1Clamp(value default minVal maxVal)
            let((v)
              v=value
              unless(numberp(v) v=default)
              RfpDcpwV1Snap(max(minVal min(maxVal v))))))
        unless(isCallable('RfpDcpwV1SigLayer)
          procedure(RfpDcpwV1SigLayer(value)
            if(member(value list("M8" "M9" "AP")) then value else "M9")))
        unless(isCallable('RfpDcpwV1GndLayer)
          procedure(RfpDcpwV1GndLayer(value)
            if(member(value list("M1" "M2" "M3" "M4" "M5" "M6" "M7" "M8"))
              then value else "M8")))
        unless(isCallable('RfpDcpwV1Box)
          procedure(RfpDcpwV1Box(x0 y0 x1 y1)
            list(
              list(RfpDcpwV1Snap(min(x0 x1))
                   RfpDcpwV1Snap(min(y0 y1)))
              list(RfpDcpwV1Snap(max(x0 x1))
                   RfpDcpwV1Snap(max(y0 y1))))))
        unless(isCallable('RfpDcpwV1Pin)
          procedure(RfpDcpwV1Pin(cv termName layer bbox)
            let((net term fig pin)
              net=dbCreateNet(cv termName)
              unless(net error("Failed to create net %s\n" termName))
              term=dbCreateTerm(net termName "inputOutput")
              unless(term error("Failed to create terminal %s\n" termName))
              fig=dbCreateRect(cv list(layer "pin") bbox)
              unless(fig error("Failed to create pin figure %s\n" termName))
              pin=dbCreatePin(net fig termName)
              unless(pin error("Failed to create pin %s\n" termName))
              errset(fig~>net=net t)
              pin)))

        effL=RfpDcpwV1Clamp(L 100.0 10.0 1000.0)
        effWsig=RfpDcpwV1Clamp(Wsig 4.0 2.0 12.0)
        effGapSig=RfpDcpwV1Clamp(GapSig 12.0 1.0 60.0)
        effExtension=RfpDcpwV1Clamp(
          GroundExtension 12.0 12.0 24.0)
        effSigLayer=RfpDcpwV1SigLayer(SigLayer)
        effGndLayer=RfpDcpwV1GndLayer(GndLayer)
        pinLen=2.0
        pinSize=2.0

        ySig10=effExtension
        ySig11=RfpDcpwV1Snap(ySig10+effWsig)
        ySig20=RfpDcpwV1Snap(ySig11+effGapSig)
        ySig21=RfpDcpwV1Snap(ySig20+effWsig)
        planeX0=RfpDcpwV1Snap(-effExtension)
        planeX1=RfpDcpwV1Snap(effL+effExtension)
        planeY0=0.0
        planeY1=RfpDcpwV1Snap(ySig21+effExtension)
        signalMidY=RfpDcpwV1Snap(
          ((ySig10+ySig11)/2.0+(ySig20+ySig21)/2.0)/2.0)
        groundPinY=RfpDcpwV1Snap(signalMidY-pinSize/2.0)

        ; Five netless rectangles form the full plane with two exact slots.
        dbCreateRect(pcCellView list(effGndLayer "drawing")
          RfpDcpwV1Box(planeX0 planeY0 0.0 planeY1))
        dbCreateRect(pcCellView list(effGndLayer "drawing")
          RfpDcpwV1Box(effL planeY0 planeX1 planeY1))
        dbCreateRect(pcCellView list(effGndLayer "drawing")
          RfpDcpwV1Box(0.0 planeY0 effL ySig10))
        dbCreateRect(pcCellView list(effGndLayer "drawing")
          RfpDcpwV1Box(0.0 ySig11 effL ySig20))
        dbCreateRect(pcCellView list(effGndLayer "drawing")
          RfpDcpwV1Box(0.0 ySig21 effL planeY1))

        ; Two intentionally netless straight signal lines occupy the slots.
        dbCreateRect(pcCellView list(effSigLayer "drawing")
          RfpDcpwV1Box(0.0 ySig10 effL ySig11))
        dbCreateRect(pcCellView list(effSigLayer "drawing")
          RfpDcpwV1Box(0.0 ySig20 effL ySig21))

        RfpDcpwV1Pin(pcCellView "P1" effSigLayer
          RfpDcpwV1Box(0.0 ySig10 pinLen ySig11))
        RfpDcpwV1Pin(pcCellView "P2" effSigLayer
          RfpDcpwV1Box(effL-pinLen ySig10 effL ySig11))
        RfpDcpwV1Pin(pcCellView "P3" effSigLayer
          RfpDcpwV1Box(0.0 ySig20 pinLen ySig21))
        RfpDcpwV1Pin(pcCellView "P4" effSigLayer
          RfpDcpwV1Box(effL-pinLen ySig20 effL ySig21))
        RfpDcpwV1Pin(pcCellView "GND_L" effGndLayer
          RfpDcpwV1Box(planeX0 groundPinY
            planeX0+pinSize groundPinY+pinSize))
        RfpDcpwV1Pin(pcCellView "GND_R" effGndLayer
          RfpDcpwV1Box(planeX1-pinSize groundPinY
            planeX1 groundPinY+pinSize))
      )
    )
    RfpDcpwV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
