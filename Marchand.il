; SPDX-License-Identifier: MIT
; Marchand balun with an enclosing ground ring and a shared differential reference.
; Call rfpInstallMarchandBalun("YourScratchLib") to create RFP_MarchandBalun_v1/layout.
; Parameters and defaults are declared in pcDefinePCell below.
; Layer names: AP, M8, M9. Geometry only, without vias or extraction models.
; Check layer mapping and physical rules before use. See README.md for test coverage.

procedure(RfpMarchandV1Callback()
  "{let((grid fineGrid)
      grid = 100.0
      fineGrid = 200.0
      cdfgData->MainLength->value = max(50.0 min(1000.0 cdfgData->MainLength->value))
      cdfgData->MainLineWidth->value = max(2.0 min(24.0 cdfgData->MainLineWidth->value))
      cdfgData->DifferentialLineWidth->value = max(2.0 min(24.0 cdfgData->DifferentialLineWidth->value))
      cdfgData->SignalVerticalGap->value = max(1.0 min(24.0 cdfgData->SignalVerticalGap->value))
      cdfgData->LowerOpeningGap->value = max(2.0 min(24.0 cdfgData->LowerOpeningGap->value))
      cdfgData->GroundSignalGap->value = max(12.0 min(24.0 cdfgData->GroundSignalGap->value))
      cdfgData->GroundWidth->value = max(2.0 min(24.0 cdfgData->GroundWidth->value))
      cdfgData->MainLength->value = pcRound(cdfgData->MainLength->value * grid) / grid
      cdfgData->LowerOpeningGap->value = pcRound(cdfgData->LowerOpeningGap->value * grid) / grid
      cdfgData->MainLineWidth->value = pcRound(cdfgData->MainLineWidth->value * fineGrid) / fineGrid
      cdfgData->DifferentialLineWidth->value = pcRound(cdfgData->DifferentialLineWidth->value * fineGrid) / fineGrid
      cdfgData->SignalVerticalGap->value = pcRound(cdfgData->SignalVerticalGap->value * fineGrid) / fineGrid
      cdfgData->GroundSignalGap->value = pcRound(cdfgData->GroundSignalGap->value * fineGrid) / fineGrid
      cdfgData->GroundWidth->value = pcRound(cdfgData->GroundWidth->value * fineGrid) / fineGrid
    }"
)

procedure(RfpMarchandV1CreateCdf(libName cellName)
  let((cell cdf cb p layerChoices old)
    cell=ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s for CDF creation\n" libName cellName))
    cdf=cdfGetBaseCellCDF(cell)
    unless(cdf cdf=cdfCreateBaseCellCDF(cell))
    foreach(paramName list("MainLength" "MainLineWidth" "DifferentialLineWidth"
                           "SignalVerticalGap" "LowerOpeningGap"
                           "GroundSignalGap" "GroundWidth" "GroundLayer"
                           "MainLayer" "LowerLayer")
      old=cdfFindParamByName(cdf paramName)
      when(old cdfDeleteParam(old))
    )
    cb=RfpMarchandV1Callback()
    layerChoices=list("M8" "M9" "AP")
    p=cdfCreateParam(cdf ?name "MainLength" ?prompt "Main Signal Length"
      ?type "float" ?defValue 500.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=50.0 p~>maxValue=1000.0
    p=cdfCreateParam(cdf ?name "MainLineWidth"
      ?prompt "Main Signal Line Width" ?type "float" ?defValue 4.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "DifferentialLineWidth"
      ?prompt "Differential Output Line Width" ?type "float" ?defValue 4.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "SignalVerticalGap"
      ?prompt "Main-to-Lower Signal Gap" ?type "float" ?defValue 2.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=1.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "LowerOpeningGap"
      ?prompt "Lower Left/Right Opening Gap" ?type "float" ?defValue 2.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "GroundSignalGap"
      ?prompt "Ground-to-Signal Gap" ?type "float" ?defValue 12.0
      ?units "lengthMetric" ?callback cb)
    p~>minValue=12.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Line Width"
      ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb)
    p~>minValue=2.0 p~>maxValue=24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "Ground Metal Layer"
      ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "MainLayer" ?prompt "Main Signal Metal Layer"
      ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfCreateParam(cdf ?name "LowerLayer" ?prompt "Lower Signal Metal Layer"
      ?type "cyclic" ?defValue "M9" ?choices layerChoices)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallMarchandBalun(libName)
  RfpMarchandV1Install(libName "RFP_MarchandBalun_v1")
)

; Original API for layouts and scripts using the short name.
procedure(rfpInstallMarchand(libName)
  RfpMarchandV1Install(libName "RFP_Marchand_v1")
)

procedure(RfpMarchandV1Install(libName cellName)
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
        (MainLength float 500.0)
        (MainLineWidth float 4.0)
        (DifferentialLineWidth float 4.0)
        (SignalVerticalGap float 2.0)
        (LowerOpeningGap float 2.0)
        (GroundSignalGap float 12.0)
        (GroundWidth float 12.0)
        (GroundLayer string "M9")
        (MainLayer string "M9")
        (LowerLayer string "M9")
      )
      let((effLength effMainLineWidth effDifferentialLineWidth effVerticalGap
            effOpeningGap effGroundGap effGroundWidth effGroundLayer effMainLayer
            effLowerLayer pinSize yBottomGround0 yBottomGround1 yLower0 yLower1
            yMain0 yMain1 yTopGround0 yTopGround1 lowerLeftEnd lowerRightStart
            groundPinY lowerPinY mainPinY giL giR goL goR sidePinY diffRefPinX)
        unless(isCallable('RfpMarchandV1SnapFine)
          procedure(RfpMarchandV1SnapFine(value)
            pcRound(value * 200.0) / 200.0
          )
        )
        unless(isCallable('RfpMarchandV1SnapEven)
          procedure(RfpMarchandV1SnapEven(value)
            pcRound(value * 100.0) / 100.0
          )
        )
        unless(isCallable('RfpMarchandV1ClampFine)
          procedure(RfpMarchandV1ClampFine(value default minVal maxVal)
            let((v)
              v=value
              unless(numberp(v) v=default)
              RfpMarchandV1SnapFine(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpMarchandV1ClampEven)
          procedure(RfpMarchandV1ClampEven(value default minVal maxVal)
            let((v)
              v=value
              unless(numberp(v) v=default)
              RfpMarchandV1SnapEven(max(minVal min(maxVal v)))
            )
          )
        )
        unless(isCallable('RfpMarchandV1LayerOrDefault)
          procedure(RfpMarchandV1LayerOrDefault(value default)
            if(member(value list("M8" "M9" "AP")) then value else default)
          )
        )
        unless(isCallable('RfpMarchandV1BBox)
          procedure(RfpMarchandV1BBox(x0 y0 x1 y1)
            list(list(x0 y0) list(x1 y1))
          )
        )
        unless(isCallable('RfpMarchandV1CreatePin)
          procedure(RfpMarchandV1CreatePin(cv termName layer bbox)
            let((net term fig pin)
              net=dbCreateNet(cv termName)
              unless(net error("Could not create net %s\n" termName))
              term=dbCreateTerm(net termName "inputOutput")
              unless(term error("Could not create terminal %s\n" termName))
              fig=dbCreateRect(cv list(layer "pin") bbox)
              unless(fig error("Could not create pin figure %s\n" termName))
              pin=dbCreatePin(net fig termName)
              unless(pin error("Could not create pin %s\n" termName))
              pin
            )
          )
        )

        effLength=RfpMarchandV1ClampEven(MainLength 500.0 50.0 1000.0)
        effMainLineWidth=RfpMarchandV1ClampFine(MainLineWidth 4.0 2.0 24.0)
        effDifferentialLineWidth=RfpMarchandV1ClampFine(
          DifferentialLineWidth 4.0 2.0 24.0)
        effVerticalGap=RfpMarchandV1ClampFine(SignalVerticalGap 2.0 1.0 24.0)
        effOpeningGap=RfpMarchandV1ClampEven(LowerOpeningGap 2.0 2.0 24.0)
        effGroundGap=RfpMarchandV1ClampFine(GroundSignalGap 12.0 12.0 24.0)
        effGroundWidth=RfpMarchandV1ClampFine(GroundWidth 12.0 2.0 24.0)
        effGroundLayer=RfpMarchandV1LayerOrDefault(GroundLayer "M9")
        effMainLayer=RfpMarchandV1LayerOrDefault(MainLayer "M9")
        effLowerLayer=RfpMarchandV1LayerOrDefault(LowerLayer "M9")
        pinSize=2.0

        yBottomGround0=0.0
        yBottomGround1=effGroundWidth
        yLower0=RfpMarchandV1SnapFine(yBottomGround1 + effGroundGap)
        yLower1=RfpMarchandV1SnapFine(yLower0 + effDifferentialLineWidth)
        yMain0=RfpMarchandV1SnapFine(yLower1 + effVerticalGap)
        yMain1=RfpMarchandV1SnapFine(yMain0 + effMainLineWidth)
        yTopGround0=RfpMarchandV1SnapFine(yMain1 + effGroundGap)
        yTopGround1=RfpMarchandV1SnapFine(yTopGround0 + effGroundWidth)
        lowerLeftEnd=RfpMarchandV1SnapFine((effLength - effOpeningGap) / 2.0)
        lowerRightStart=RfpMarchandV1SnapFine(lowerLeftEnd + effOpeningGap)
        giL=RfpMarchandV1SnapFine(-effGroundGap)
        giR=RfpMarchandV1SnapFine(effLength + effGroundGap)
        goL=RfpMarchandV1SnapFine(giL - effGroundWidth)
        goR=RfpMarchandV1SnapFine(giR + effGroundWidth)

        ; Four netless rectangles form the ground ring.
        dbCreateRect(pcCellView list(effGroundLayer "drawing")
          RfpMarchandV1BBox(goL yBottomGround0 giL yTopGround1))
        dbCreateRect(pcCellView list(effGroundLayer "drawing")
          RfpMarchandV1BBox(giR yBottomGround0 goR yTopGround1))
        dbCreateRect(pcCellView list(effGroundLayer "drawing")
          RfpMarchandV1BBox(giL yBottomGround0 giR yBottomGround1))
        dbCreateRect(pcCellView list(effGroundLayer "drawing")
          RfpMarchandV1BBox(giL yTopGround0 giR yTopGround1))
        dbCreateRect(pcCellView list(effMainLayer "drawing")
          RfpMarchandV1BBox(0.0 yMain0 effLength yMain1))
        dbCreateRect(pcCellView list(effLowerLayer "drawing")
          RfpMarchandV1BBox(0.0 yLower0 lowerLeftEnd yLower1))
        dbCreateRect(pcCellView list(effLowerLayer "drawing")
          RfpMarchandV1BBox(lowerRightStart yLower0 effLength yLower1))

        groundPinY=RfpMarchandV1SnapFine((effGroundWidth - pinSize) / 2.0)
        lowerPinY=RfpMarchandV1SnapFine(
          yLower0 + (effDifferentialLineWidth - pinSize) / 2.0)
        mainPinY=RfpMarchandV1SnapFine(
          yMain0 + (effMainLineWidth - pinSize) / 2.0)
        sidePinY=RfpMarchandV1SnapFine((yTopGround1 - pinSize) / 2.0)
        diffRefPinX=RfpMarchandV1SnapFine((effLength - pinSize) / 2.0)
        RfpMarchandV1CreatePin(pcCellView "AVSSBL" effGroundLayer
          RfpMarchandV1BBox(goL groundPinY (goL+pinSize) (groundPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "AVSSBR" effGroundLayer
          RfpMarchandV1BBox((goR-pinSize) groundPinY goR (groundPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "AVSSTL" effGroundLayer
          RfpMarchandV1BBox(goL (yTopGround0+groundPinY) (goL+pinSize)
            (yTopGround0+groundPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "AVSSTR" effGroundLayer
          RfpMarchandV1BBox((goR-pinSize) (yTopGround0+groundPinY) goR
            (yTopGround0+groundPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "AVSS_REF_L" effGroundLayer
          RfpMarchandV1BBox(goL sidePinY (goL+pinSize) (sidePinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "AVSS_REF_R" effGroundLayer
          RfpMarchandV1BBox((goR-pinSize) sidePinY goR (sidePinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "IN" effMainLayer
          RfpMarchandV1BBox(0.0 mainPinY pinSize (mainPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "OPEN" effMainLayer
          RfpMarchandV1BBox((effLength-pinSize) mainPinY effLength
            (mainPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "SL" effLowerLayer
          RfpMarchandV1BBox(0.0 lowerPinY pinSize (lowerPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "DiffN" effLowerLayer
          RfpMarchandV1BBox((lowerLeftEnd-pinSize) lowerPinY lowerLeftEnd
            (lowerPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "DiffP" effLowerLayer
          RfpMarchandV1BBox(lowerRightStart lowerPinY (lowerRightStart+pinSize)
            (lowerPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "AVSS_REF_DIFF" effGroundLayer
          RfpMarchandV1BBox(diffRefPinX groundPinY (diffRefPinX+pinSize)
            (groundPinY+pinSize)))
        RfpMarchandV1CreatePin(pcCellView "SR" effLowerLayer
          RfpMarchandV1BBox((effLength-pinSize) lowerPinY effLength
            (lowerPinY+pinSize)))
      )
    )
    RfpMarchandV1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
