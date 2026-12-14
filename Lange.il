; SPDX-License-Identifier: MIT
; Differential coupled lines with independent signal layers and two side references.
; Call rfpInstallDifferentialLange("YourScratchLib") to create RFP_DifferentialLange_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpLangeV1Snap(v)
  pcRound(v*200.0)/200.0
)

procedure(RfpLangeV1Clamp(v d lo hi)
  unless(numberp(v) v=d)
  RfpLangeV1Snap(max(lo min(hi v)))
)

procedure(RfpLangeV1Layer(v d)
  if(member(v list("M8" "M9" "AP")) then v else d)
)

procedure(RfpLangeV1Rect(cv lpp x0 y0 x1 y1)
  dbCreateRect(cv lpp list(
    list(RfpLangeV1Snap(min(x0 x1))
         RfpLangeV1Snap(min(y0 y1)))
    list(RfpLangeV1Snap(max(x0 x1))
         RfpLangeV1Snap(max(y0 y1)))))
)

procedure(RfpLangeV1NewPin(cv name layer x0 y0 x1 y1)
  let((net term fig pin)
    net=dbCreateNet(cv name)
    unless(net error("Could not create net %s\n" name))
    term=dbCreateTerm(net name "inputOutput")
    unless(term error("Could not create terminal %s\n" name))
    fig=RfpLangeV1Rect(cv list(layer "pin") x0 y0 x1 y1)
    unless(fig error("Could not create pin figure %s\n" name))
    pin=dbCreatePin(net fig name)
    unless(pin error("Could not create pin %s\n" name))
    errset(fig~>net=net t)
    pin
  )
)

procedure(RfpLangeV1Callback()
  "{let((grid)
      grid=200.0
      cdfgData->SignalLineWidth->value=max(2.0 min(12.0 cdfgData->SignalLineWidth->value))
      cdfgData->InnerGap->value=max(1.0 min(12.0 cdfgData->InnerGap->value))
      cdfgData->OuterInnerGap->value=max(1.0 min(12.0 cdfgData->OuterInnerGap->value))
      cdfgData->CoupledLength->value=max(100.0 min(500.0 cdfgData->CoupledLength->value))
      cdfgData->GroundWidth->value=max(12.0 min(24.0 cdfgData->GroundWidth->value))
      cdfgData->SignalGroundGap->value=max(12.0 min(24.0 cdfgData->SignalGroundGap->value))
      cdfgData->SignalLineWidth->value=pcRound(cdfgData->SignalLineWidth->value*grid)/grid
      cdfgData->InnerGap->value=pcRound(cdfgData->InnerGap->value*grid)/grid
      cdfgData->OuterInnerGap->value=pcRound(cdfgData->OuterInnerGap->value*grid)/grid
      cdfgData->CoupledLength->value=pcRound(cdfgData->CoupledLength->value*grid)/grid
      cdfgData->GroundWidth->value=pcRound(cdfgData->GroundWidth->value*grid)/grid
      cdfgData->SignalGroundGap->value=pcRound(cdfgData->SignalGroundGap->value*grid)/grid
    }"
)

procedure(RfpLangeV1CreateCdf(libName cellName)
  let((cell cdf old cb p layers)
    cell=ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s for CDF creation\n" libName cellName))
    cdf=cdfGetBaseCellCDF(cell)
    unless(cdf cdf=cdfCreateBaseCellCDF(cell))
    foreach(name list("SignalLineWidth" "InnerGap" "OuterInnerGap"
                      "CoupledLength" "GroundWidth" "SignalGroundGap"
                      "Q_P_Layer" "Diff_P_Layer" "Diff_N_Layer"
                      "Q_N_Layer" "LineWidth" "LineGap" "GroundGap"
                      "LineLength" "SigLayer" "GndLayer")
      old=cdfFindParamByName(cdf name)
      when(old cdfDeleteParam(old)))
    cb=RfpLangeV1Callback()
    p=cdfCreateParam(cdf ?name "SignalLineWidth"
      ?prompt "Four Signal Lines Width" ?type "float" ?defValue 4.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "InnerGap"
      ?prompt "Middle Two Signal Lines Gap" ?type "float" ?defValue 1.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "OuterInnerGap"
      ?prompt "Outer To Inner Signal Line Gap" ?type "float"
      ?defValue 1.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "CoupledLength"
      ?prompt "Coupled Line Length" ?type "float" ?defValue 135.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=100.0 p~>maxValue=500.0
    p=cdfCreateParam(cdf ?name "GroundWidth"
      ?prompt "Ground Ring Width" ?type "float" ?defValue 12.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=12.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "SignalGroundGap"
      ?prompt "Signal Union To Ground Ring Gap" ?type "float"
      ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=12.0 p~>maxValue=24.0
    layers=list("M8" "M9" "AP")
    cdfCreateParam(cdf ?name "Q_P_Layer"
      ?prompt "Q_P To ISO_P Signal Layer" ?type "cyclic"
      ?defValue "M9" ?choices layers)
    cdfCreateParam(cdf ?name "Diff_P_Layer"
      ?prompt "Diff_P To I_P Signal Layer" ?type "cyclic"
      ?defValue "M9" ?choices layers)
    cdfCreateParam(cdf ?name "Diff_N_Layer"
      ?prompt "Diff_N To I_N Signal Layer" ?type "cyclic"
      ?defValue "M9" ?choices layers)
    cdfCreateParam(cdf ?name "Q_N_Layer"
      ?prompt "Q_N To ISO_N Signal Layer" ?type "cyclic"
      ?defValue "M9" ?choices layers)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallDifferentialLange(libName)
  RfpLangeV1Install(libName "RFP_DifferentialLange_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallLange(libName)
  RfpLangeV1Install(libName "RFP_Lange_v1")
)

procedure(RfpLangeV1Install(libName cellName)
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
        (SignalLineWidth float 4.0)
        (InnerGap float 1.0)
        (OuterInnerGap float 1.0)
        (CoupledLength float 135.0)
        (GroundWidth float 12.0)
        (SignalGroundGap float 12.0)
        (Q_P_Layer string "M9")
        (Diff_P_Layer string "M9")
        (Diff_N_Layer string "M9")
        (Q_N_Layer string "M9")
      )
      prog(()
        unless(isCallable('RfpLangeV1Snap)
          procedure(RfpLangeV1Snap(v)
            pcRound(v*200.0)/200.0))
        unless(isCallable('RfpLangeV1Clamp)
          procedure(RfpLangeV1Clamp(v d lo hi)
            unless(numberp(v) v=d)
            RfpLangeV1Snap(max(lo min(hi v)))))
        unless(isCallable('RfpLangeV1Layer)
          procedure(RfpLangeV1Layer(v d)
            if(member(v list("M8" "M9" "AP")) then v else d)))
        unless(isCallable('RfpLangeV1Rect)
          procedure(RfpLangeV1Rect(cv lpp x0 y0 x1 y1)
            dbCreateRect(cv lpp list(
              list(RfpLangeV1Snap(min(x0 x1))
                   RfpLangeV1Snap(min(y0 y1)))
              list(RfpLangeV1Snap(max(x0 x1))
                   RfpLangeV1Snap(max(y0 y1)))))))
        unless(isCallable('RfpLangeV1NewPin)
          procedure(RfpLangeV1NewPin(cv name layer x0 y0 x1 y1)
            let((net term fig pin)
              net=dbCreateNet(cv name)
              unless(net error("Could not create net %s\n" name))
              term=dbCreateTerm(net name "inputOutput")
              unless(term error("Could not create terminal %s\n" name))
              fig=RfpLangeV1Rect(
                cv list(layer "pin") x0 y0 x1 y1)
              unless(fig error("Could not create pin figure %s\n" name))
              pin=dbCreatePin(net fig name)
              unless(pin error("Could not create pin %s\n" name))
              errset(fig~>net=net t)
              pin)))

        let((w innerGap outerGap lineLength groundWidth groundGap pinSize
              qpLayer dpLayer dnLayer qnLayer qp0 qp1 dp0 dp1 dn0 dn1
              qn0 qn1 signalTop cQP cDP cDN cQN giL giR giB giT
              goL goR goB goT sidePinLX sidePinRX sidePinY)
          w=RfpLangeV1Clamp(SignalLineWidth 4.0 2.0 12.0)
          innerGap=RfpLangeV1Clamp(InnerGap 1.0 1.0 12.0)
          outerGap=RfpLangeV1Clamp(OuterInnerGap 1.0 1.0 12.0)
          lineLength=RfpLangeV1Clamp(
            CoupledLength 135.0 100.0 500.0)
          groundWidth=RfpLangeV1Clamp(GroundWidth 12.0 12.0 24.0)
          groundGap=RfpLangeV1Clamp(
            SignalGroundGap 12.0 12.0 24.0)
          qpLayer=RfpLangeV1Layer(Q_P_Layer "M9")
          dpLayer=RfpLangeV1Layer(Diff_P_Layer "M9")
          dnLayer=RfpLangeV1Layer(Diff_N_Layer "M9")
          qnLayer=RfpLangeV1Layer(Q_N_Layer "M9")
          pinSize=2.0

          ; Bottom-to-top ordering and signal geometry follow the coupled-line geometry.
          qp0=0.0
          qp1=RfpLangeV1Snap(qp0+w)
          dp0=RfpLangeV1Snap(qp1+outerGap)
          dp1=RfpLangeV1Snap(dp0+w)
          dn0=RfpLangeV1Snap(dp1+innerGap)
          dn1=RfpLangeV1Snap(dn0+w)
          qn0=RfpLangeV1Snap(dn1+outerGap)
          qn1=RfpLangeV1Snap(qn0+w)
          signalTop=qn1

          ; The ring inner boundary is GroundGap away from the complete signal
          ; bbox in all four directions; GroundWidth expands it outward.
          giL=RfpLangeV1Snap(-groundGap)
          giR=RfpLangeV1Snap(lineLength+groundGap)
          giB=RfpLangeV1Snap(-groundGap)
          giT=RfpLangeV1Snap(signalTop+groundGap)
          goL=RfpLangeV1Snap(giL-groundWidth)
          goR=RfpLangeV1Snap(giR+groundWidth)
          goB=RfpLangeV1Snap(giB-groundWidth)
          goT=RfpLangeV1Snap(giT+groundWidth)

          ; Four intentionally netless M9 rectangles form the closed ring.
          RfpLangeV1Rect(
            pcCellView list("M9" "drawing") goL goB giL goT)
          RfpLangeV1Rect(
            pcCellView list("M9" "drawing") giR goB goR goT)
          RfpLangeV1Rect(
            pcCellView list("M9" "drawing") giL goB giR giB)
          RfpLangeV1Rect(
            pcCellView list("M9" "drawing") giL giT giR goT)

          ; Four netless straight signal rectangles use independent layers.
          RfpLangeV1Rect(
            pcCellView list(qpLayer "drawing") 0.0 qp0 lineLength qp1)
          RfpLangeV1Rect(
            pcCellView list(dpLayer "drawing") 0.0 dp0 lineLength dp1)
          RfpLangeV1Rect(
            pcCellView list(dnLayer "drawing") 0.0 dn0 lineLength dn1)
          RfpLangeV1Rect(
            pcCellView list(qnLayer "drawing") 0.0 qn0 lineLength qn1)

          cQP=RfpLangeV1Snap((qp0+qp1)/2.0)
          cDP=RfpLangeV1Snap((dp0+dp1)/2.0)
          cDN=RfpLangeV1Snap((dn0+dn1)/2.0)
          cQN=RfpLangeV1Snap((qn0+qn1)/2.0)
          sidePinLX=RfpLangeV1Snap((goL+giL-pinSize)/2.0)
          sidePinRX=RfpLangeV1Snap((giR+goR-pinSize)/2.0)
          sidePinY=RfpLangeV1Snap((goB+goT-pinSize)/2.0)

          ; Each signal pin follows its conductor layer. Ground pins are fixed
          ; 2x2um M9 and centered in X and Y within the side rails.
          RfpLangeV1NewPin(pcCellView "Diff_N" dnLayer
            0.0 cDN-1.0 pinSize cDN+1.0)
          RfpLangeV1NewPin(pcCellView "Diff_P" dpLayer
            0.0 cDP-1.0 pinSize cDP+1.0)
          RfpLangeV1NewPin(pcCellView "I_N" dnLayer
            lineLength-pinSize cDN-1.0 lineLength cDN+1.0)
          RfpLangeV1NewPin(pcCellView "I_P" dpLayer
            lineLength-pinSize cDP-1.0 lineLength cDP+1.0)
          RfpLangeV1NewPin(pcCellView "Q_N" qnLayer
            0.0 cQN-1.0 pinSize cQN+1.0)
          RfpLangeV1NewPin(pcCellView "Q_P" qpLayer
            0.0 cQP-1.0 pinSize cQP+1.0)
          RfpLangeV1NewPin(pcCellView "ISO_N" qnLayer
            lineLength-pinSize cQN-1.0 lineLength cQN+1.0)
          RfpLangeV1NewPin(pcCellView "ISO_P" qpLayer
            lineLength-pinSize cQP-1.0 lineLength cQP+1.0)
          RfpLangeV1NewPin(pcCellView "AVSSL" "M9"
            sidePinLX sidePinY sidePinLX+pinSize sidePinY+pinSize)
          RfpLangeV1NewPin(pcCellView "AVSSR" "M9"
            sidePinRX sidePinY sidePinRX+pinSize sidePinY+pinSize)
        )
      )
    )
    RfpLangeV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
