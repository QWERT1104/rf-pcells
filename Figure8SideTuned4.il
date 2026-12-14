; SPDX-License-Identifier: MIT
; Figure-eight primary with grounded side loops and four central tuning sections.
; rfpInstallFigure8SideTuned4("YourScratchLib") creates RFP_Figure8SideTuned4_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

procedure(RfpFigure8SideTuned4V1Callback()
  "{let((g rg maxGap)
      g=200.0 rg=100.0
      cdfgData->InnerW->value=max(30.0 min(600.0 cdfgData->InnerW->value))
      cdfgData->InnerH->value=max(30.0 min(400.0 cdfgData->InnerH->value))
      cdfgData->LineW->value=max(6.0 min(36.0 cdfgData->LineW->value))
      cdfgData->PinGap->value=max(2.0 min(36.0 cdfgData->PinGap->value))
      cdfgData->SwitchLineW->value=max(1.0 min(6.0 cdfgData->SwitchLineW->value))
      cdfgData->SwitchPinSize->value=max(0.4 min(2.0 cdfgData->SwitchPinSize->value))
      cdfgData->TaperRatio->value=max(0.1 min(5.0 cdfgData->TaperRatio->value))
      cdfgData->TuneLineW->value=max(2.0 min(12.0 cdfgData->TuneLineW->value))
      cdfgData->SecondarySectionYOffset->value=max(-10.0 min(20.0 cdfgData->SecondarySectionYOffset->value))
      cdfgData->PrimarySecondaryXOffset->value=max(-10.0 min(20.0 cdfgData->PrimarySecondaryXOffset->value))
      cdfgData->PrimarySecondaryOuterYOffset->value=max(-10.0 min(20.0 cdfgData->PrimarySecondaryOuterYOffset->value))
      cdfgData->PrimarySecondaryCenterYOffset->value=max(-10.0 min(20.0 cdfgData->PrimarySecondaryCenterYOffset->value))
      cdfgData->GroundGapX->value=max(12.0 min(24.0 cdfgData->GroundGapX->value))
      cdfgData->GroundGapY->value=max(12.0 min(24.0 cdfgData->GroundGapY->value))
      cdfgData->GroundWidth->value=max(12.0 min(24.0 cdfgData->GroundWidth->value))
      maxGap=max(2.0 cdfgData->GroundGapX->value-2.0)
      cdfgData->PinGap->value=min(cdfgData->PinGap->value maxGap)
      foreach(p list(cdfgData->InnerW cdfgData->InnerH cdfgData->LineW cdfgData->PinGap
                     cdfgData->SwitchLineW cdfgData->SwitchPinSize cdfgData->TuneLineW
                     cdfgData->SecondarySectionYOffset cdfgData->PrimarySecondaryXOffset
                     cdfgData->PrimarySecondaryOuterYOffset cdfgData->PrimarySecondaryCenterYOffset
                     cdfgData->GroundGapX cdfgData->GroundGapY cdfgData->GroundWidth)
        p->value=pcRound(p->value*g)/g)
      cdfgData->TaperRatio->value=pcRound(cdfgData->TaperRatio->value*rg)/rg
    }"
)

procedure(RfpFigure8SideTuned4V1CreateCdf(libName cellName)
  let((cell cdf old cb p tuneChoices groundChoices)
    cell=ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s\n" libName cellName))
    cdf=cdfGetBaseCellCDF(cell)
    unless(cdf cdf=cdfCreateBaseCellCDF(cell))
    foreach(name list("InnerW" "InnerH" "LineW" "PinGap" "SwitchLineW" "SwitchPinSize"
                      "TaperRatio" "TuneLineW" "SecondarySectionYOffset" "PrimarySecondaryXOffset"
                      "PrimarySecondaryOuterYOffset" "PrimarySecondaryCenterYOffset"
                      "SecondaryGroupXScale" "SecondaryGroupGap" "GroundStacked"
                      "Secondary13Layer" "Secondary24Layer" "Secondary1Flip" "Secondary2Flip"
                      "Secondary3Flip" "Secondary4Flip" "FlipAllSecondaries" "GroundGap" "GroundGapX" "GroundGapY"
                      "GroundWidth" "GroundLayer")
      old=cdfFindParamByName(cdf name) when(old cdfDeleteParam(old)))
    cb=RfpFigure8SideTuned4V1Callback()
    tuneChoices=list("M8" "AP") groundChoices=list("M8" "M9" "AP")
    p=cdfCreateParam(cdf ?name "InnerW" ?prompt "Figure-Eight Width Parameter" ?type "float" ?defValue 50.0 ?units "lengthMetric" ?callback cb) p~>minValue=30.0 p~>maxValue=600.0
    p=cdfCreateParam(cdf ?name "InnerH" ?prompt "Per-Lobe Height Parameter" ?type "float" ?defValue 34.0 ?units "lengthMetric" ?callback cb) p~>minValue=30.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "LineW" ?prompt "Primary M9 Line Width" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb) p~>minValue=6.0 p~>maxValue=36.0
    p=cdfCreateParam(cdf ?name "PinGap" ?prompt "Signal Pin Opening Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb) p~>minValue=2.0 p~>maxValue=36.0
    p=cdfCreateParam(cdf ?name "SwitchLineW" ?prompt "M9 Mode-Switch Connection Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb) p~>minValue=1.0 p~>maxValue=6.0
    p=cdfCreateParam(cdf ?name "SwitchPinSize" ?prompt "M9 Mode-Switch Pin Size" ?type "float" ?defValue 1.0 ?units "lengthMetric" ?callback cb) p~>minValue=0.4 p~>maxValue=2.0
    p=cdfCreateParam(cdf ?name "TaperRatio" ?prompt "Adjacent Tuning-Section Height Ratio" ?type "float" ?defValue 1.3 ?callback cb) p~>minValue=0.1 p~>maxValue=5.0
    p=cdfCreateParam(cdf ?name "TuneLineW" ?prompt "Magnetic Tuning Coil Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb) p~>minValue=2.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "SecondarySectionYOffset" ?prompt "Signed Y Offset Between Tuning Sections" ?type "float" ?defValue -2.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "PrimarySecondaryXOffset" ?prompt "Signed Primary-Tuning Left/Right Offset" ?type "float" ?defValue -2.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "PrimarySecondaryOuterYOffset" ?prompt "Signed Outer-Edge Tuning Offset Per Lobe" ?type "float" ?defValue -3.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "PrimarySecondaryCenterYOffset" ?prompt "Signed Center-Edge Tuning Offset Per Lobe" ?type "float" ?defValue -5.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    cdfCreateParam(cdf ?name "Secondary13Layer" ?prompt "Tuning Sections 1 and 3 Layer" ?type "cyclic" ?defValue "M8" ?choices tuneChoices)
    cdfCreateParam(cdf ?name "Secondary24Layer" ?prompt "Tuning Sections 2 and 4 Layer" ?type "cyclic" ?defValue "AP" ?choices tuneChoices)
    cdfCreateParam(cdf ?name "Secondary1Flip" ?prompt "Flip Tuning Section 1" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "Secondary2Flip" ?prompt "Flip Tuning Section 2" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "Secondary3Flip" ?prompt "Flip Tuning Section 3" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "Secondary4Flip" ?prompt "Flip Tuning Section 4" ?type "boolean" ?defValue nil)
    cdfCreateParam(cdf ?name "FlipAllSecondaries" ?prompt "Flip All Secondary Coils Vertically" ?type "boolean" ?defValue nil)
    p=cdfCreateParam(cdf ?name "GroundGapX" ?prompt "Ground Ring X Gap From Primary" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb) p~>minValue=12.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "GroundGapY" ?prompt "Ground Ring Y Gap From Primary" ?type "float" ?defValue 24.0 ?units "lengthMetric" ?callback cb) p~>minValue=12.0 p~>maxValue=24.0
    p=cdfCreateParam(cdf ?name "GroundWidth" ?prompt "Ground Ring Width" ?type "float" ?defValue 12.0 ?units "lengthMetric" ?callback cb) p~>minValue=12.0 p~>maxValue=24.0
    cdfCreateParam(cdf ?name "GroundLayer" ?prompt "Ground Ring Layer" ?type "cyclic" ?defValue "M9" ?choices groundChoices)
    cdfSaveCDF(cdf)
  )
)

procedure(rfpInstallFigure8SideTuned4(libName)
  let((lib cellName)
    cellName = "RFP_Figure8SideTuned4_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(list(lib cellName "layout" "maskLayout")
      ((InnerW float 50.0) (InnerH float 34.0) (LineW float 6.0) (PinGap float 2.0)
       (SwitchLineW float 2.0) (SwitchPinSize float 1.0) (TaperRatio float 1.3)
       (TuneLineW float 2.0) (SecondarySectionYOffset float -2.0)
       (PrimarySecondaryXOffset float -2.0) (PrimarySecondaryOuterYOffset float -3.0)
       (PrimarySecondaryCenterYOffset float -5.0) (Secondary13Layer string "M8")
       (Secondary24Layer string "AP") (Secondary1Flip boolean nil) (Secondary2Flip boolean nil)
       (Secondary3Flip boolean nil) (Secondary4Flip boolean nil) (FlipAllSecondaries boolean nil)
       (GroundGapX float 24.0) (GroundGapY float 24.0) (GroundWidth float 12.0) (GroundLayer string "M9"))
      prog(()

        unless(isCallable('RfpFigure8SideTuned4V1Snap) procedure(RfpFigure8SideTuned4V1Snap(v) pcRound(v*200.0)/200.0))
        unless(isCallable('RfpFigure8SideTuned4V1Clamp) procedure(RfpFigure8SideTuned4V1Clamp(v d lo hi) unless(numberp(v) v=d) RfpFigure8SideTuned4V1Snap(max(lo min(hi v)))))
        unless(isCallable('RfpFigure8SideTuned4V1Ratio) procedure(RfpFigure8SideTuned4V1Ratio(v) unless(numberp(v) v=1.3) pcRound(max(0.1 min(5.0 v))*100.0)/100.0))
        unless(isCallable('RfpFigure8SideTuned4V1TuneLayer) procedure(RfpFigure8SideTuned4V1TuneLayer(v d) if(member(v list("M8" "AP")) then v else d)))
        unless(isCallable('RfpFigure8SideTuned4V1GroundLayer) procedure(RfpFigure8SideTuned4V1GroundLayer(v) if(member(v list("M8" "M9" "AP")) then v else "M9")))
        unless(isCallable('RfpFigure8SideTuned4V1Require) procedure(RfpFigure8SideTuned4V1Require(ok msg) unless(ok error("Invalid parameter: %s\n" msg))))
        unless(isCallable('RfpFigure8SideTuned4V1Rect) procedure(RfpFigure8SideTuned4V1Rect(cv lpp x0 y0 x1 y1) dbCreateRect(cv lpp list(list(RfpFigure8SideTuned4V1Snap(min(x0 x1)) RfpFigure8SideTuned4V1Snap(min(y0 y1))) list(RfpFigure8SideTuned4V1Snap(max(x0 x1)) RfpFigure8SideTuned4V1Snap(max(y0 y1)))))))
        unless(isCallable('RfpFigure8SideTuned4V1Assign) procedure(RfpFigure8SideTuned4V1Assign(fig net) when(fig && net errset(fig~>net=net t)) fig))
        unless(isCallable('RfpFigure8SideTuned4V1NewPin) procedure(RfpFigure8SideTuned4V1NewPin(cv name layer x0 y0 x1 y1) let((net term fig) net=dbCreateNet(cv name) term=dbCreateTerm(net name "inputOutput") fig=RfpFigure8SideTuned4V1Rect(cv list(layer "pin") x0 y0 x1 y1) dbCreatePin(net fig name) RfpFigure8SideTuned4V1Assign(fig net) list(net term fig))))
        unless(isCallable('RfpFigure8SideTuned4V1AddPin) procedure(RfpFigure8SideTuned4V1AddPin(cv net layer x0 y0 x1 y1) let((fig) fig=RfpFigure8SideTuned4V1Rect(cv list(layer "pin") x0 y0 x1 y1) dbCreatePin(net fig) RfpFigure8SideTuned4V1Assign(fig net) fig)))
        unless(isCallable('RfpFigure8SideTuned4V1CenterLoop)
          procedure(RfpFigure8SideTuned4V1CenterLoop(cv layer xl yb xr yt line gap pName nName flip)
            let((cx gl gr py)
              cx=RfpFigure8SideTuned4V1Snap((xl+xr)/2.0) gl=RfpFigure8SideTuned4V1Snap(cx-gap/2.0) gr=RfpFigure8SideTuned4V1Snap(cx+gap/2.0)
              RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yb xl+line yt)
              RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xr-line yb xr yt)
              if(flip then prog(()
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yb xr yb+line)
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yt-line gl yt)
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") gr yt-line xr yt)
                py=yt-line+max(0.0 (line-2.0)/2.0))
              else prog(()
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yt-line xr yt)
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yb gl yb+line)
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") gr yb xr yb+line)
                py=yb+max(0.0 (line-2.0)/2.0)))
              RfpFigure8SideTuned4V1NewPin(cv pName layer gl-2.0 py gl py+2.0)
              RfpFigure8SideTuned4V1NewPin(cv nName layer gr py gr+2.0 py+2.0)))
        )
        unless(isCallable('RfpFigure8SideTuned4V1CenterCt)
          procedure(RfpFigure8SideTuned4V1CenterCt(cv name layer xl yb xr yt line flip)
            let((cx py) cx=RfpFigure8SideTuned4V1Snap((xl+xr)/2.0)
              py=if(flip then yb+max(0.0 (line-2.0)/2.0) else yt-line+max(0.0 (line-2.0)/2.0))
              RfpFigure8SideTuned4V1NewPin(cv name layer cx-1.0 py cx+1.0 py+2.0)))
        )
        unless(isCallable('RfpFigure8SideTuned4V1Contact)
          procedure(RfpFigure8SideTuned4V1Contact(cv key x y width height net)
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
        unless(isCallable('RfpFigure8SideTuned4V1BridgeContact)
          procedure(RfpFigure8SideTuned4V1BridgeContact(cv key x0 y0 x1 y1)
            RfpFigure8SideTuned4V1Contact(cv key (x0+x1)/2.0 (y0+y1)/2.0 abs(x1-x0) abs(y1-y0) nil)))
        unless(isCallable('RfpFigure8SideTuned4V1AutoVias)
          procedure(RfpFigure8SideTuned4V1AutoVias(cv secLayer groundLayer x0 y0 x1 y1)
            unless(secLayer==groundLayer
              when((secLayer=="M8" && groundLayer=="AP") || (secLayer=="AP" && groundLayer=="M8")
                RfpFigure8SideTuned4V1Rect(cv list("M9" "drawing") x0 y0 x1 y1))
              when((secLayer=="M8" && groundLayer=="M9") || (secLayer=="M9" && groundLayer=="M8") || (secLayer=="M8" && groundLayer=="AP") || (secLayer=="AP" && groundLayer=="M8")
                RfpFigure8SideTuned4V1BridgeContact(cv "M8_M9" x0 y0 x1 y1))
              when((secLayer=="AP" && groundLayer=="M9") || (secLayer=="M9" && groundLayer=="AP") || (secLayer=="M8" && groundLayer=="AP") || (secLayer=="AP" && groundLayer=="M8")
                RfpFigure8SideTuned4V1BridgeContact(cv "M9_AP" x0 y0 x1 y1))))
        )
        unless(isCallable('RfpFigure8SideTuned4V1SideLoop)
          procedure(RfpFigure8SideTuned4V1SideLoop(cv side layer xl yb xr yt line gap leftName rightName flip groundLayer)
            let((py sx0 sx1 overlapW gx0 gx1 pinLayer)
              overlapW=if(layer=="AP" || groundLayer=="AP" then max(4.0 line) else line)
              if(side=="LEFT" then prog(() gx0=xl-overlapW gx1=xl
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") gx0 yb gx1 yt)
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xr-line yb xr yt))
              else prog(() gx0=xr gx1=xr+overlapW
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yb xl+line yt)
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") gx0 yb gx1 yt)))
              if(flip then prog(()
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") if(side=="LEFT" then gx0 else xl) yb if(side=="LEFT" then xr else gx1) yb+line)
                py=yt-line+max(0.0 (line-2.0)/2.0)
                if(side=="LEFT" then prog(() sx0=xl+gap sx1=sx0+2.0 RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") sx0 yt-line xr yt))
                else prog(() sx1=xr-gap sx0=sx1-2.0 RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yt-line sx1 yt))))
              else prog(()
                RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") if(side=="LEFT" then gx0 else xl) yt-line if(side=="LEFT" then xr else gx1) yt)
                py=yb+max(0.0 (line-2.0)/2.0)
                if(side=="LEFT" then prog(() sx0=xl+gap sx1=sx0+2.0 RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") sx0 yb xr yb+line))
                else prog(() sx1=xr-gap sx0=sx1-2.0 RfpFigure8SideTuned4V1Rect(cv list(layer "drawing") xl yb sx1 yb+line)))))
              pinLayer=cond((layer=="M8" || groundLayer=="M8" "M8") (layer=="M9" || groundLayer=="M9" "M9") (t "AP"))
              if(side=="LEFT" then prog(()
                RfpFigure8SideTuned4V1NewPin(cv leftName pinLayer xl-2.0 py xl py+2.0)
                RfpFigure8SideTuned4V1NewPin(cv rightName layer sx0 py sx1 py+2.0))
              else prog(()
                RfpFigure8SideTuned4V1NewPin(cv leftName layer sx0 py sx1 py+2.0)
                RfpFigure8SideTuned4V1NewPin(cv rightName pinLayer xr py xr+2.0 py+2.0)))
              RfpFigure8SideTuned4V1AutoVias(cv layer groundLayer gx0 yb gx1 yt)))
        )
        let((w h lw gap switchW switchPin ratio tuneW secGap xOff outerOff centerOff
              l13 l24 globalFlip f1 f2 f3 f4 tf1 tf2 tf3 tf4 gGapX gGapY gWidth gLayer
              outerW totalH cx leftGap rightGap apertureLeft apertureRight apertureBottom apertureTop
              secLeft secRight secOuter secTotal r2 r3 ih1 ih2 ih3 oh1 oh2 oh3 oh4
              b1b b1t b2b b2t b3b b3t b4b b4t t1b t1t t2b t2t t3b t3t t4b t4t
              giL giR giB giT goL goR goB goT leftXL leftXR rightXL rightXR
              avssData avssNet fig data p1Net p2Net p3Net p4Net ctNet
              pinY topPinY swLX0 swLX1 swRX0 swRX1 botTop topBottom swCy)
          w=RfpFigure8SideTuned4V1Clamp(InnerW 50.0 30.0 600.0)
          h=RfpFigure8SideTuned4V1Clamp(InnerH 34.0 30.0 400.0)
          lw=RfpFigure8SideTuned4V1Clamp(LineW 6.0 6.0 36.0)
          gGapX=RfpFigure8SideTuned4V1Clamp(GroundGapX 24.0 12.0 24.0)
          gGapY=RfpFigure8SideTuned4V1Clamp(GroundGapY 24.0 12.0 24.0)
          gap=min(RfpFigure8SideTuned4V1Clamp(PinGap 2.0 2.0 36.0) max(2.0 gGapX-2.0))
          switchW=RfpFigure8SideTuned4V1Clamp(SwitchLineW 2.0 1.0 6.0)
          switchPin=RfpFigure8SideTuned4V1Clamp(SwitchPinSize 1.0 0.4 2.0)
          ratio=RfpFigure8SideTuned4V1Ratio(TaperRatio)
          tuneW=RfpFigure8SideTuned4V1Clamp(TuneLineW 2.0 2.0 12.0)
          secGap=RfpFigure8SideTuned4V1Clamp(SecondarySectionYOffset -2.0 -10.0 20.0)
          xOff=RfpFigure8SideTuned4V1Clamp(PrimarySecondaryXOffset -2.0 -10.0 20.0)
          outerOff=RfpFigure8SideTuned4V1Clamp(PrimarySecondaryOuterYOffset -3.0 -10.0 20.0)
          centerOff=RfpFigure8SideTuned4V1Clamp(PrimarySecondaryCenterYOffset -5.0 -10.0 20.0)
          l13=RfpFigure8SideTuned4V1TuneLayer(Secondary13Layer "M8") l24=RfpFigure8SideTuned4V1TuneLayer(Secondary24Layer "AP")
          globalFlip=if(FlipAllSecondaries==t then t else nil)
          f1=if(globalFlip then if(Secondary1Flip==t then nil else t) else if(Secondary1Flip==t then t else nil))
          f2=if(globalFlip then if(Secondary2Flip==t then nil else t) else if(Secondary2Flip==t then t else nil))
          f3=if(globalFlip then if(Secondary3Flip==t then nil else t) else if(Secondary3Flip==t then t else nil))
          f4=if(globalFlip then if(Secondary4Flip==t then nil else t) else if(Secondary4Flip==t then t else nil))
          tf1=if(f1 then nil else t) tf2=if(f2 then nil else t) tf3=if(f3 then nil else t) tf4=if(f4 then nil else t)
          gWidth=RfpFigure8SideTuned4V1Clamp(GroundWidth 12.0 12.0 24.0) gLayer=RfpFigure8SideTuned4V1GroundLayer(GroundLayer)
          outerW=RfpFigure8SideTuned4V1Snap(w+lw) totalH=RfpFigure8SideTuned4V1Snap(2.0*(h+lw)) cx=outerW/2.0
          leftGap=cx-gap/2.0 rightGap=cx+gap/2.0
          apertureLeft=lw apertureRight=outerW-lw apertureBottom=lw apertureTop=h
          secLeft=RfpFigure8SideTuned4V1Snap(apertureLeft+xOff) secRight=RfpFigure8SideTuned4V1Snap(apertureRight-xOff) secOuter=secRight-secLeft
          RfpFigure8SideTuned4V1Require(secOuter>2.0*tuneW "Central tuning width must exceed 2*TuneLineW")
          RfpFigure8SideTuned4V1Require(gap<=secOuter-4.0 "PinGap too large for central tuning group")
          RfpFigure8SideTuned4V1Require(gGapX>=gap+2.0 "PinGap leaves no side-group signal landing")
          secTotal=RfpFigure8SideTuned4V1Snap(h-lw-outerOff-centerOff-3.0*secGap)
          RfpFigure8SideTuned4V1Require(secTotal>8.0*tuneW "Tuning height must exceed 8*TuneLineW")
          r2=ratio*ratio r3=r2*ratio ih1=RfpFigure8SideTuned4V1Snap((secTotal-8.0*tuneW)/(1.0+ratio+r2+r3))
          ih2=RfpFigure8SideTuned4V1Snap(ratio*ih1) ih3=RfpFigure8SideTuned4V1Snap(r2*ih1)
          oh1=ih1+2.0*tuneW oh2=ih2+2.0*tuneW oh3=ih3+2.0*tuneW oh4=RfpFigure8SideTuned4V1Snap(secTotal-oh1-oh2-oh3)
          RfpFigure8SideTuned4V1Require(oh4>2.0*tuneW "Fourth tuning section inner height must be positive")
          b1b=RfpFigure8SideTuned4V1Snap(apertureBottom+outerOff) b1t=RfpFigure8SideTuned4V1Snap(b1b+oh1)
          b2b=RfpFigure8SideTuned4V1Snap(b1t+secGap) b2t=RfpFigure8SideTuned4V1Snap(b2b+oh2)
          b3b=RfpFigure8SideTuned4V1Snap(b2t+secGap) b3t=RfpFigure8SideTuned4V1Snap(b3b+oh3)
          b4b=RfpFigure8SideTuned4V1Snap(b3t+secGap) b4t=RfpFigure8SideTuned4V1Snap(b4b+oh4)
          t1b=totalH-b1t t1t=totalH-b1b t2b=totalH-b2t t2t=totalH-b2b
          t3b=totalH-b3t t3t=totalH-b3b t4b=totalH-b4t t4t=totalH-b4b
          giL=-gGapX giR=outerW+gGapX giB=-gGapY giT=totalH+gGapY
          goL=giL-gWidth goR=giR+gWidth goB=giB-gWidth goT=giT+gWidth
          leftXL=giL leftXR=tuneW rightXL=outerW-tuneW rightXR=giR
          avssData=RfpFigure8SideTuned4V1NewPin(pcCellView "AVSS" gLayer cx-1.0 (goB+giB)/2.0-1.0 cx+1.0 (goB+giB)/2.0+1.0) avssNet=car(avssData)
          foreach(bb list(list(goL goB giL goT) list(giR goB goR goT) list(giL goB giR giB) list(giL giT giR goT))
            fig=RfpFigure8SideTuned4V1Rect(pcCellView list(gLayer "drawing") car(bb) cadr(bb) caddr(bb) cadddr(bb)) RfpFigure8SideTuned4V1Assign(fig avssNet))
          RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") 0.0 0.0 lw totalH)
          RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") outerW-lw 0.0 outerW totalH)
          fig=RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") 0.0 h outerW h+2.0*lw)
          pinY=(lw-2.0)/2.0 topPinY=totalH-pinY-2.0
          data=RfpFigure8SideTuned4V1NewPin(pcCellView "P3" "M9" leftGap-2.0 pinY leftGap pinY+2.0) p3Net=car(data)
          RfpFigure8SideTuned4V1Assign(RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") 0.0 0.0 leftGap lw) p3Net)
          data=RfpFigure8SideTuned4V1NewPin(pcCellView "P4" "M9" rightGap pinY rightGap+2.0 pinY+2.0) p4Net=car(data)
          RfpFigure8SideTuned4V1Assign(RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") rightGap 0.0 outerW lw) p4Net)
          data=RfpFigure8SideTuned4V1NewPin(pcCellView "P1" "M9" leftGap-2.0 topPinY leftGap topPinY+2.0) p1Net=car(data)
          RfpFigure8SideTuned4V1Assign(RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") 0.0 totalH-lw leftGap totalH) p1Net)
          data=RfpFigure8SideTuned4V1NewPin(pcCellView "P2" "M9" rightGap topPinY rightGap+2.0 topPinY+2.0) p2Net=car(data)
          RfpFigure8SideTuned4V1Assign(RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") rightGap totalH-lw outerW totalH) p2Net)
          data=RfpFigure8SideTuned4V1NewPin(pcCellView "CT" "M9" cx-1.0 h+lw-1.0 cx+1.0 h+lw+1.0) ctNet=car(data) RfpFigure8SideTuned4V1Assign(fig ctNet)
          swLX0=leftGap-switchW swLX1=leftGap swRX0=rightGap swRX1=rightGap+switchW botTop=h-1.0 topBottom=h+2.0*lw+1.0
          fig=RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") swLX0 0.0 swLX1 botTop) RfpFigure8SideTuned4V1Assign(fig p3Net)
          fig=RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") swRX0 0.0 swRX1 botTop) RfpFigure8SideTuned4V1Assign(fig p4Net)
          fig=RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") swLX0 topBottom swLX1 totalH) RfpFigure8SideTuned4V1Assign(fig p1Net)
          fig=RfpFigure8SideTuned4V1Rect(pcCellView list("M9" "drawing") swRX0 topBottom swRX1 totalH) RfpFigure8SideTuned4V1Assign(fig p2Net)
          swCy=botTop-switchPin/2.0
          RfpFigure8SideTuned4V1NewPin(pcCellView "SW3" "M9" leftGap-switchW/2.0-switchPin/2.0 swCy-switchPin/2.0 leftGap-switchW/2.0+switchPin/2.0 swCy+switchPin/2.0)
          RfpFigure8SideTuned4V1NewPin(pcCellView "SW4" "M9" rightGap+switchW/2.0-switchPin/2.0 swCy-switchPin/2.0 rightGap+switchW/2.0+switchPin/2.0 swCy+switchPin/2.0)
          swCy=topBottom+switchPin/2.0
          RfpFigure8SideTuned4V1NewPin(pcCellView "SW1" "M9" leftGap-switchW/2.0-switchPin/2.0 swCy-switchPin/2.0 leftGap-switchW/2.0+switchPin/2.0 swCy+switchPin/2.0)
          RfpFigure8SideTuned4V1NewPin(pcCellView "SW2" "M9" rightGap+switchW/2.0-switchPin/2.0 swCy-switchPin/2.0 rightGap+switchW/2.0+switchPin/2.0 swCy+switchPin/2.0)
          foreach(s list(list(1 l13 b1b b1t f1 t1b t1t tf1) list(2 l24 b2b b2t f2 t2b t2t tf2)
                              list(3 l13 b3b b3t f3 t3b t3t tf3) list(4 l24 b4b b4t f4 t4b t4t tf4))
            let((idx layer bb bt bf tb tt topf pBase)
              idx=car(s) layer=cadr(s) bb=caddr(s) bt=cadddr(s) bf=car(cddddr(s))
              tb=cadr(cddddr(s)) tt=caddr(cddddr(s)) topf=cadddr(cddddr(s))
              pBase=2*idx-1
              RfpFigure8SideTuned4V1CenterLoop(pcCellView layer secLeft bb secRight bt tuneW gap sprintf(nil "CTR_BOT_TUNE_P%d" pBase) sprintf(nil "CTR_BOT_TUNE_P%d" pBase+1) bf)
              RfpFigure8SideTuned4V1CenterCt(pcCellView sprintf(nil "CTR_BOT_TUNE_CT%d" idx) layer secLeft bb secRight bt tuneW bf)
              RfpFigure8SideTuned4V1CenterLoop(pcCellView layer secLeft tb secRight tt tuneW gap sprintf(nil "CTR_TOP_TUNE_P%d" pBase) sprintf(nil "CTR_TOP_TUNE_P%d" pBase+1) topf)
              RfpFigure8SideTuned4V1CenterCt(pcCellView sprintf(nil "CTR_TOP_TUNE_CT%d" idx) layer secLeft tb secRight tt tuneW topf)
              RfpFigure8SideTuned4V1SideLoop(pcCellView "LEFT" layer leftXL bb leftXR bt tuneW gap sprintf(nil "LEFT_BOT_TUNE_P%d" pBase) sprintf(nil "LEFT_BOT_TUNE_P%d" pBase+1) bf gLayer)
              RfpFigure8SideTuned4V1SideLoop(pcCellView "RIGHT" layer rightXL bb rightXR bt tuneW gap sprintf(nil "RIGHT_BOT_TUNE_P%d" pBase) sprintf(nil "RIGHT_BOT_TUNE_P%d" pBase+1) bf gLayer)
              RfpFigure8SideTuned4V1SideLoop(pcCellView "LEFT" layer leftXL tb leftXR tt tuneW gap sprintf(nil "LEFT_TOP_TUNE_P%d" pBase) sprintf(nil "LEFT_TOP_TUNE_P%d" pBase+1) topf gLayer)
              RfpFigure8SideTuned4V1SideLoop(pcCellView "RIGHT" layer rightXL tb rightXR tt tuneW gap sprintf(nil "RIGHT_TOP_TUNE_P%d" pBase) sprintf(nil "RIGHT_TOP_TUNE_P%d" pBase+1) topf gLayer)
            ))
        )
      ))
    RfpFigure8SideTuned4V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
