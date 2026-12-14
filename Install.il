; SPDX-License-Identifier: MIT
; Load this file from the repository root and call rfpInstallAll("YourScratchLib").
; An existing target aborts the batch before installation starts.
procedure(rfpInstallAll(libName)
  unless(stringp(libName) && strlen(libName)>0 && ddGetObj(libName)
    error("Choose an existing technology-bound library.\n"))
  foreach(cellName list(
    "RFP_Mom_v1"
    "RFP_Dcpw_v1"
    "RFP_Marchand_v1"
    "RFP_Lange_v1"
    "RFP_Split4_v1"
    "RFP_Split2_v1"
    "RFP_Split3_v1"
    "RFP_Fold1_v1"
    "RFP_Fold3_v1"
    "RFP_Fold4_v1"
    "RFP_Eight1_v1"
    "RFP_Eight2_v1"
    "RFP_Eight3_v1"
    "RFP_Rect4_v1"
  )
    when(ddGetObj(libName cellName)
      error("Refusing to overwrite %s/%s\n" libName cellName))
  )
  load("./Mom.il")
  rfpInstallMom(libName)
  load("./Dcpw.il")
  rfpInstallDcpw(libName)
  load("./Marchand.il")
  rfpInstallMarchand(libName)
  load("./Lange.il")
  rfpInstallLange(libName)
  load("./Split4.il")
  rfpInstallSplit4(libName)
  load("./Split2.il")
  rfpInstallSplit2(libName)
  load("./Split3.il")
  rfpInstallSplit3(libName)
  load("./Fold1.il")
  rfpInstallFold1(libName)
  load("./Fold3.il")
  rfpInstallFold3(libName)
  load("./Fold4.il")
  rfpInstallFold4(libName)
  load("./Eight1.il")
  rfpInstallEight1(libName)
  load("./Eight2.il")
  rfpInstallEight2(libName)
  load("./Eight3.il")
  rfpInstallEight3(libName)
  load("./Rect4.il")
  rfpInstallRect4(libName)
  t
)
