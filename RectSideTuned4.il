; SPDX-License-Identifier: MIT
; Rectangular primary with side loops and reversible central sections.
; rfpInstallRectSideTuned4("YourScratchLib") creates RFP_RectSideTuned4_v1/layout.
; See REFERENCE.md for inputs, checks and limitations.
; Run map_vias.py first. Uses one standard via per contact.

procedure(RfpRectSideTuned4V1Callback()
  "{let((g rg maxGap maxPinGapBySecondary)
      g=200.0 rg=100.0
      cdfgData->OuterW->value=max(20.0 min(400.0 cdfgData->OuterW->value))
      cdfgData->OuterH->value=max(22.0 min(400.0 cdfgData->OuterH->value))
      cdfgData->OuterLineW->value=max(6.0 min(36.0 cdfgData->OuterLineW->value))
      cdfgData->PinGap->value=max(2.0 min(20.0 cdfgData->PinGap->value))
      cdfgData->TaperRatio->value=max(0.1 min(5.0 cdfgData->TaperRatio->value))
      cdfgData->TuneLineW->value=max(2.0 min(12.0 cdfgData->TuneLineW->value))
      cdfgData->SecondarySectionYOffset->value=max(-10.0 min(20.0 cdfgData->SecondarySectionYOffset->value))
      cdfgData->PrimarySecondaryXOffset->value=max(-10.0 min(20.0 cdfgData->PrimarySecondaryXOffset->value))
      cdfgData->PrimarySecondaryBottomYOffset->value=max(-10.0 min(20.0 cdfgData->PrimarySecondaryBottomYOffset->value))
      cdfgData->PrimarySecondaryTopYOffset->value=max(-10.0 min(20.0 cdfgData->PrimarySecondaryTopYOffset->value))
      cdfgData->GroundGapX->value=max(12.0 min(24.0 cdfgData->GroundGapX->value))
      cdfgData->GroundGapY->value=max(12.0 min(24.0 cdfgData->GroundGapY->value))
      cdfgData->GroundWidth->value=max(12.0 min(24.0 cdfgData->GroundWidth->value))
      maxPinGapBySecondary=max(2.0 min(20.0 cdfgData->OuterW->value-2.0*cdfgData->PrimarySecondaryXOffset->value-4.0))
      maxGap=max(2.0 cdfgData->GroundGapX->value-2.0)
      cdfgData->PinGap->value=min(cdfgData->PinGap->value maxPinGapBySecondary maxGap)
      foreach(p list(cdfgData->OuterW cdfgData->OuterH cdfgData->OuterLineW cdfgData->PinGap
                     cdfgData->TuneLineW cdfgData->SecondarySectionYOffset
                     cdfgData->PrimarySecondaryXOffset cdfgData->PrimarySecondaryBottomYOffset
                     cdfgData->PrimarySecondaryTopYOffset cdfgData->GroundGapX
                     cdfgData->GroundGapY cdfgData->GroundWidth)
        p->value=pcRound(p->value*g)/g)
      cdfgData->TaperRatio->value=pcRound(cdfgData->TaperRatio->value*rg)/rg
    }"
)

procedure(RfpRectSideTuned4V1CreateCdf(libName cellName)
  let((cell cdf old cb p tuneChoices groundChoices)
    cell=ddGetObj(libName cellName)
    unless(cell error("Missing cell %s/%s\n" libName cellName))
    cdf=cdfGetBaseCellCDF(cell)
    unless(cdf cdf=cdfCreateBaseCellCDF(cell))
    foreach(name list("OuterW" "OuterH" "OuterLineW" "PinGap" "TaperRatio" "TuneLineW"
                      "InnerW" "InnerH" "LineW" "SwitchLineW" "SwitchPinSize" "InnerLineW"
                      "SecondarySectionYOffset" "PrimarySecondaryXOffset"
                      "PrimarySecondaryOuterYOffset" "PrimarySecondaryCenterYOffset"
                      "PrimarySecondaryBottomYOffset" "PrimarySecondaryTopYOffset"
                      "Secondary13Layer" "Secondary24Layer" "Secondary1Flip" "Secondary2Flip"
                      "Secondary3Flip" "Secondary4Flip" "FlipAllSecondaries"
                      "GroundGap" "GroundGapX" "GroundGapY" "GroundWidth" "GroundLayer")
      old=cdfFindParamByName(cdf name) when(old cdfDeleteParam(old)))
    cb=RfpRectSideTuned4V1Callback()
    tuneChoices=list("M8" "AP") groundChoices=list("M8" "M9" "AP")
    p=cdfCreateParam(cdf ?name "OuterW" ?prompt "Primary Inner Window Width" ?type "float" ?defValue 44.0 ?units "lengthMetric" ?callback cb) p~>minValue=20.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "OuterH" ?prompt "Primary Inner Window Height" ?type "float" ?defValue 28.0 ?units "lengthMetric" ?callback cb) p~>minValue=22.0 p~>maxValue=400.0
    p=cdfCreateParam(cdf ?name "OuterLineW" ?prompt "Primary M9 Line Width" ?type "float" ?defValue 6.0 ?units "lengthMetric" ?callback cb) p~>minValue=6.0 p~>maxValue=36.0
    p=cdfCreateParam(cdf ?name "PinGap" ?prompt "Signal Pin Opening Gap" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb) p~>minValue=2.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "TaperRatio" ?prompt "Adjacent Tuning-Section Height Ratio" ?type "float" ?defValue 1.3 ?callback cb) p~>minValue=0.1 p~>maxValue=5.0
    p=cdfCreateParam(cdf ?name "TuneLineW" ?prompt "Magnetic Tuning Coil Line Width" ?type "float" ?defValue 2.0 ?units "lengthMetric" ?callback cb) p~>minValue=2.0 p~>maxValue=12.0
    p=cdfCreateParam(cdf ?name "SecondarySectionYOffset" ?prompt "Signed Y Offset Between Tuning Sections" ?type "float" ?defValue -2.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "PrimarySecondaryXOffset" ?prompt "Signed Primary-Tuning Left/Right Offset" ?type "float" ?defValue -2.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "PrimarySecondaryBottomYOffset" ?prompt "Signed Primary-Tuning Bottom Y Offset" ?type "float" ?defValue -3.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
    p=cdfCreateParam(cdf ?name "PrimarySecondaryTopYOffset" ?prompt "Signed Primary-Tuning Top Y Offset" ?type "float" ?defValue -5.0 ?units "lengthMetric" ?callback cb) p~>minValue=-10.0 p~>maxValue=20.0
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

procedure(rfpInstallRectSideTuned4(libName)
  let((lib cellName)
    cellName = "RFP_RectSideTuned4_v1"
    unless(stringp(libName) && strlen(libName)>0 error("Missing library name\n"))
    lib = ddGetObj(libName)
    unless(lib error("Unknown library %s\n" libName))
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
    pcDefinePCell(list(lib cellName "layout" "maskLayout")
      ((OuterW float 44.0) (OuterH float 28.0) (OuterLineW float 6.0) (PinGap float 2.0)
       (TaperRatio float 1.3) (TuneLineW float 2.0) (SecondarySectionYOffset float -2.0)
       (PrimarySecondaryXOffset float -2.0) (PrimarySecondaryBottomYOffset float -3.0)
       (PrimarySecondaryTopYOffset float -5.0) (Secondary13Layer string "M8")
       (Secondary24Layer string "AP") (Secondary1Flip boolean nil) (Secondary2Flip boolean nil)
       (Secondary3Flip boolean nil) (Secondary4Flip boolean nil) (FlipAllSecondaries boolean nil)
       (GroundGapX float 24.0) (GroundGapY float 24.0) (GroundWidth float 12.0) (GroundLayer string "M9"))
      prog(()

        unless(isCallable('RfpRectSideTuned4V1Snap) procedure(RfpRectSideTuned4V1Snap(v) pcRound(v*200.0)/200.0))
        unless(isCallable('RfpRectSideTuned4V1Clamp) procedure(RfpRectSideTuned4V1Clamp(v d lo hi) unless(numberp(v) v=d) RfpRectSideTuned4V1Snap(max(lo min(hi v)))))
        unless(isCallable('RfpRectSideTuned4V1Ratio) procedure(RfpRectSideTuned4V1Ratio(v) unless(numberp(v) v=1.3) pcRound(max(0.1 min(5.0 v))*100.0)/100.0))
        unless(isCallable('RfpRectSideTuned4V1TuneLayer) procedure(RfpRectSideTuned4V1TuneLayer(v d) if(member(v list("M8" "AP")) then v else d)))
        unless(isCallable('RfpRectSideTuned4V1GroundLayer) procedure(RfpRectSideTuned4V1GroundLayer(v) if(member(v list("M8" "M9" "AP")) then v else "M9")))
        unless(isCallable('RfpRectSideTuned4V1Require) procedure(RfpRectSideTuned4V1Require(ok msg) unless(ok error("Invalid parameter: %s\n" msg))))
        unless(isCallable('RfpRectSideTuned4V1Rect) procedure(RfpRectSideTuned4V1Rect(cv lpp x0 y0 x1 y1) dbCreateRect(cv lpp list(list(RfpRectSideTuned4V1Snap(min(x0 x1)) RfpRectSideTuned4V1Snap(min(y0 y1))) list(RfpRectSideTuned4V1Snap(max(x0 x1)) RfpRectSideTuned4V1Snap(max(y0 y1)))))))
        unless(isCallable('RfpRectSideTuned4V1Assign) procedure(RfpRectSideTuned4V1Assign(fig net) when(fig && net errset(fig~>net=net t)) fig))
        unless(isCallable('RfpRectSideTuned4V1NewPin) procedure(RfpRectSideTuned4V1NewPin(cv name layer x0 y0 x1 y1) let((net term fig) net=dbCreateNet(cv name) term=dbCreateTerm(net name "inputOutput") fig=RfpRectSideTuned4V1Rect(cv list(layer "pin") x0 y0 x1 y1) dbCreatePin(net fig name) RfpRectSideTuned4V1Assign(fig net) list(net term fig))))
        unless(isCallable('RfpRectSideTuned4V1CenterLoop)
          procedure(RfpRectSideTuned4V1CenterLoop(cv layer xl yb xr yt line gap pName nName flip)
            let((cx gl gr py)
              cx=RfpRectSideTuned4V1Snap((xl+xr)/2.0) gl=RfpRectSideTuned4V1Snap(cx-gap/2.0) gr=RfpRectSideTuned4V1Snap(cx+gap/2.0)
              RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yb xl+line yt)
              RfpRectSideTuned4V1Rect(cv list(layer "drawing") xr-line yb xr yt)
              if(flip then prog(()
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yb xr yb+line)
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yt-line gl yt)
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") gr yt-line xr yt)
                py=yt-line+max(0.0 (line-2.0)/2.0))
              else prog(()
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yt-line xr yt)
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yb gl yb+line)
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") gr yb xr yb+line)
                py=yb+max(0.0 (line-2.0)/2.0)))
              RfpRectSideTuned4V1NewPin(cv pName layer gl-2.0 py gl py+2.0)
              RfpRectSideTuned4V1NewPin(cv nName layer gr py gr+2.0 py+2.0)))
        )
        unless(isCallable('RfpRectSideTuned4V1CenterCt)
          procedure(RfpRectSideTuned4V1CenterCt(cv name layer xl yb xr yt line flip)
            let((cx py) cx=RfpRectSideTuned4V1Snap((xl+xr)/2.0)
              py=if(flip then yb+max(0.0 (line-2.0)/2.0) else yt-line+max(0.0 (line-2.0)/2.0))
              RfpRectSideTuned4V1NewPin(cv name layer cx-1.0 py cx+1.0 py+2.0)))
        )
        unless(isCallable('RfpRectSideTuned4V1Contact)
          procedure(RfpRectSideTuned4V1Contact(cv key x y width height net)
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
        unless(isCallable('RfpRectSideTuned4V1BridgeContact)
          procedure(RfpRectSideTuned4V1BridgeContact(cv key x0 y0 x1 y1)
            RfpRectSideTuned4V1Contact(cv key (x0+x1)/2.0 (y0+y1)/2.0 abs(x1-x0) abs(y1-y0) nil)))
        unless(isCallable('RfpRectSideTuned4V1AutoVias)
          procedure(RfpRectSideTuned4V1AutoVias(cv secLayer groundLayer x0 y0 x1 y1)
            unless(secLayer==groundLayer
              when((secLayer=="M8" && groundLayer=="AP") || (secLayer=="AP" && groundLayer=="M8") RfpRectSideTuned4V1Rect(cv list("M9" "drawing") x0 y0 x1 y1))
              when((secLayer=="M8" && groundLayer=="M9") || (secLayer=="M9" && groundLayer=="M8") || (secLayer=="M8" && groundLayer=="AP") || (secLayer=="AP" && groundLayer=="M8") RfpRectSideTuned4V1BridgeContact(cv "M8_M9" x0 y0 x1 y1))
              when((secLayer=="AP" && groundLayer=="M9") || (secLayer=="M9" && groundLayer=="AP") || (secLayer=="M8" && groundLayer=="AP") || (secLayer=="AP" && groundLayer=="M8") RfpRectSideTuned4V1BridgeContact(cv "M9_AP" x0 y0 x1 y1))))
        )
        unless(isCallable('RfpRectSideTuned4V1SideLoop)
          procedure(RfpRectSideTuned4V1SideLoop(cv side layer xl yb xr yt line gap leftName rightName flip groundLayer)
            let((py sx0 sx1 overlapW gx0 gx1 pinLayer)
              overlapW=if(layer=="AP" || groundLayer=="AP" then max(4.0 line) else line)
              if(side=="LEFT" then prog(() gx0=xl-overlapW gx1=xl
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") gx0 yb gx1 yt)
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") xr-line yb xr yt))
              else prog(() gx0=xr gx1=xr+overlapW
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yb xl+line yt)
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") gx0 yb gx1 yt)))
              if(flip then prog(()
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") if(side=="LEFT" then gx0 else xl) yb if(side=="LEFT" then xr else gx1) yb+line)
                py=yt-line+max(0.0 (line-2.0)/2.0)
                if(side=="LEFT" then prog(() sx0=xl+gap sx1=sx0+2.0 RfpRectSideTuned4V1Rect(cv list(layer "drawing") sx0 yt-line xr yt))
                else prog(() sx1=xr-gap sx0=sx1-2.0 RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yt-line sx1 yt))))
              else prog(()
                RfpRectSideTuned4V1Rect(cv list(layer "drawing") if(side=="LEFT" then gx0 else xl) yt-line if(side=="LEFT" then xr else gx1) yt)
                py=yb+max(0.0 (line-2.0)/2.0)
                if(side=="LEFT" then prog(() sx0=xl+gap sx1=sx0+2.0 RfpRectSideTuned4V1Rect(cv list(layer "drawing") sx0 yb xr yb+line))
                else prog(() sx1=xr-gap sx0=sx1-2.0 RfpRectSideTuned4V1Rect(cv list(layer "drawing") xl yb sx1 yb+line)))))
              pinLayer=cond((layer=="M8" || groundLayer=="M8" "M8") (layer=="M9" || groundLayer=="M9" "M9") (t "AP"))
              if(side=="LEFT" then prog(()
                RfpRectSideTuned4V1NewPin(cv leftName pinLayer xl-2.0 py xl py+2.0)
                RfpRectSideTuned4V1NewPin(cv rightName layer sx0 py sx1 py+2.0))
              else prog(()
                RfpRectSideTuned4V1NewPin(cv leftName layer sx0 py sx1 py+2.0)
                RfpRectSideTuned4V1NewPin(cv rightName pinLayer xr py xr+2.0 py+2.0)))
              RfpRectSideTuned4V1AutoVias(cv layer groundLayer gx0 yb gx1 yt)))
        )
        let((innerW innerH primaryLine gap ratio tuneW secGap xOff bottomOff topOff
              l13 l24 globalFlip f1 f2 f3 f4 gGapX gGapY gWidth gLayer
              primaryOuterLeft primaryOuterBottom primaryOuterRight primaryOuterTop
              primaryInnerLeft primaryInnerBottom primaryInnerRight primaryInnerTop cx
              secLeft secRight secOuter secTotal r2 r3 ih1 ih2 ih3 oh1 oh2 oh3 oh4
              s1b s1t s2b s2t s3b s3t s4b s4t giL giR giB giT goL goR goB goT
              leftXL leftXR rightXL rightXR avssData avssNet fig pinY ctY)
          innerW=RfpRectSideTuned4V1Clamp(OuterW 44.0 20.0 400.0)
          innerH=RfpRectSideTuned4V1Clamp(OuterH 28.0 22.0 400.0)
          primaryLine=RfpRectSideTuned4V1Clamp(OuterLineW 6.0 6.0 36.0)
          gGapX=RfpRectSideTuned4V1Clamp(GroundGapX 24.0 12.0 24.0)
          gGapY=RfpRectSideTuned4V1Clamp(GroundGapY 24.0 12.0 24.0)
          gap=min(RfpRectSideTuned4V1Clamp(PinGap 2.0 2.0 20.0) max(2.0 gGapX-2.0))
          ratio=RfpRectSideTuned4V1Ratio(TaperRatio)
          tuneW=RfpRectSideTuned4V1Clamp(TuneLineW 2.0 2.0 12.0)
          secGap=RfpRectSideTuned4V1Clamp(SecondarySectionYOffset -2.0 -10.0 20.0)
          xOff=RfpRectSideTuned4V1Clamp(PrimarySecondaryXOffset -2.0 -10.0 20.0)
          bottomOff=RfpRectSideTuned4V1Clamp(PrimarySecondaryBottomYOffset -3.0 -10.0 20.0)
          topOff=RfpRectSideTuned4V1Clamp(PrimarySecondaryTopYOffset -5.0 -10.0 20.0)
          l13=RfpRectSideTuned4V1TuneLayer(Secondary13Layer "M8") l24=RfpRectSideTuned4V1TuneLayer(Secondary24Layer "AP")
          globalFlip=if(FlipAllSecondaries==t then t else nil)
          f1=if(globalFlip then if(Secondary1Flip==t then nil else t) else if(Secondary1Flip==t then t else nil))
          f2=if(globalFlip then if(Secondary2Flip==t then nil else t) else if(Secondary2Flip==t then t else nil))
          f3=if(globalFlip then if(Secondary3Flip==t then nil else t) else if(Secondary3Flip==t then t else nil))
          f4=if(globalFlip then if(Secondary4Flip==t then nil else t) else if(Secondary4Flip==t then t else nil))
          gWidth=RfpRectSideTuned4V1Clamp(GroundWidth 12.0 12.0 24.0) gLayer=RfpRectSideTuned4V1GroundLayer(GroundLayer)
          primaryOuterLeft=0.0 primaryOuterBottom=0.0
          primaryOuterRight=RfpRectSideTuned4V1Snap(innerW+2.0*primaryLine)
          primaryOuterTop=RfpRectSideTuned4V1Snap(innerH+2.0*primaryLine)
          primaryInnerLeft=primaryLine primaryInnerBottom=primaryLine
          primaryInnerRight=RfpRectSideTuned4V1Snap(primaryLine+innerW)
          primaryInnerTop=RfpRectSideTuned4V1Snap(primaryLine+innerH)
          cx=RfpRectSideTuned4V1Snap(primaryOuterRight/2.0)
          secLeft=RfpRectSideTuned4V1Snap(primaryInnerLeft+xOff)
          secRight=RfpRectSideTuned4V1Snap(primaryInnerRight-xOff) secOuter=secRight-secLeft
          RfpRectSideTuned4V1Require(secOuter>2.0*tuneW "Central tuning width must exceed 2*TuneLineW")
          RfpRectSideTuned4V1Require(gap<=secOuter-4.0 "PinGap too large for central tuning group")
          RfpRectSideTuned4V1Require(gGapX>=gap+2.0 "PinGap leaves no side-group signal landing")
          secTotal=RfpRectSideTuned4V1Snap(innerH-bottomOff-topOff-3.0*secGap)
          RfpRectSideTuned4V1Require(secTotal>8.0*tuneW "Tuning height must exceed 8*TuneLineW")
          r2=ratio*ratio r3=r2*ratio ih1=RfpRectSideTuned4V1Snap((secTotal-8.0*tuneW)/(1.0+ratio+r2+r3))
          ih2=RfpRectSideTuned4V1Snap(ratio*ih1) ih3=RfpRectSideTuned4V1Snap(r2*ih1)
          oh1=ih1+2.0*tuneW oh2=ih2+2.0*tuneW oh3=ih3+2.0*tuneW oh4=RfpRectSideTuned4V1Snap(secTotal-oh1-oh2-oh3)
          RfpRectSideTuned4V1Require(ih1>0.0 && ih2>0.0 && ih3>0.0 && oh4>2.0*tuneW "Every tuning-section inner height must be positive")
          s1b=RfpRectSideTuned4V1Snap(primaryInnerBottom+bottomOff) s1t=RfpRectSideTuned4V1Snap(s1b+oh1)
          s2b=RfpRectSideTuned4V1Snap(s1t+secGap) s2t=RfpRectSideTuned4V1Snap(s2b+oh2)
          s3b=RfpRectSideTuned4V1Snap(s2t+secGap) s3t=RfpRectSideTuned4V1Snap(s3b+oh3)
          s4b=RfpRectSideTuned4V1Snap(s3t+secGap) s4t=RfpRectSideTuned4V1Snap(s4b+oh4)
          giL=-gGapX giR=primaryOuterRight+gGapX giB=-gGapY giT=primaryOuterTop+gGapY
          goL=giL-gWidth goR=giR+gWidth goB=giB-gWidth goT=giT+gWidth
          leftXL=giL leftXR=tuneW rightXL=primaryOuterRight-tuneW rightXR=giR
          avssData=RfpRectSideTuned4V1NewPin(pcCellView "AVSS" gLayer cx-1.0 (goB+giB)/2.0-1.0 cx+1.0 (goB+giB)/2.0+1.0) avssNet=car(avssData)
          foreach(bb list(list(goL goB giL goT) list(giR goB goR goT) list(giL goB giR giB) list(giL giT giR goT))
            fig=RfpRectSideTuned4V1Rect(pcCellView list(gLayer "drawing") car(bb) cadr(bb) caddr(bb) cadddr(bb)) RfpRectSideTuned4V1Assign(fig avssNet))
          RfpRectSideTuned4V1Rect(pcCellView list("M9" "drawing") primaryOuterLeft primaryOuterBottom primaryOuterLeft+primaryLine primaryOuterTop)
          RfpRectSideTuned4V1Rect(pcCellView list("M9" "drawing") primaryOuterRight-primaryLine primaryOuterBottom primaryOuterRight primaryOuterTop)
          RfpRectSideTuned4V1Rect(pcCellView list("M9" "drawing") primaryOuterLeft primaryOuterTop-primaryLine primaryOuterRight primaryOuterTop)
          RfpRectSideTuned4V1Rect(pcCellView list("M9" "drawing") primaryOuterLeft primaryOuterBottom cx-gap/2.0 primaryOuterBottom+primaryLine)
          RfpRectSideTuned4V1Rect(pcCellView list("M9" "drawing") cx+gap/2.0 primaryOuterBottom primaryOuterRight primaryOuterBottom+primaryLine)
          pinY=primaryOuterBottom+max(0.0 (primaryLine-2.0)/2.0)
          RfpRectSideTuned4V1NewPin(pcCellView "P1" "M9" cx-gap/2.0-2.0 pinY cx-gap/2.0 pinY+2.0)
          RfpRectSideTuned4V1NewPin(pcCellView "P2" "M9" cx+gap/2.0 pinY cx+gap/2.0+2.0 pinY+2.0)
          ctY=primaryOuterTop-primaryLine+max(0.0 (primaryLine-2.0)/2.0)
          RfpRectSideTuned4V1NewPin(pcCellView "CT" "M9" cx-1.0 ctY cx+1.0 ctY+2.0)
          foreach(s list(list(1 l13 s1b s1t f1) list(2 l24 s2b s2t f2) list(3 l13 s3b s3t f3) list(4 l24 s4b s4t f4))
            let((idx layer sb st sf pBase)
              idx=car(s) layer=cadr(s) sb=caddr(s) st=cadddr(s) sf=car(cddddr(s)) pBase=2*idx-1
              RfpRectSideTuned4V1CenterLoop(pcCellView layer secLeft sb secRight st tuneW gap sprintf(nil "CTR_TUNE_P%d" pBase) sprintf(nil "CTR_TUNE_P%d" pBase+1) sf)
              RfpRectSideTuned4V1CenterCt(pcCellView sprintf(nil "CTR_TUNE_CT%d" idx) layer secLeft sb secRight st tuneW sf)
              RfpRectSideTuned4V1SideLoop(pcCellView "LEFT" layer leftXL sb leftXR st tuneW gap sprintf(nil "LEFT_TUNE_P%d" pBase) sprintf(nil "LEFT_TUNE_P%d" pBase+1) sf gLayer)
              RfpRectSideTuned4V1SideLoop(pcCellView "RIGHT" layer rightXL sb rightXR st tuneW gap sprintf(nil "RIGHT_TUNE_P%d" pBase) sprintf(nil "RIGHT_TUNE_P%d" pBase+1) sf gLayer)
            ))
        )
      ))
    RfpRectSideTuned4V1CreateCdf(libName cellName)
    printf("Installed %s/%s/layout\n" libName cellName)
    cellName
  )
)
