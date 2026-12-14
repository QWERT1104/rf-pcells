# Private via mapping

Seven optional generators connect adjacent layers using one default standard via object at each contact site. The via definition can contain multiple cuts. The generator checks that its bounding box fits the landing. Size the contacts for the required current and validate all enclosures in your own technology.

1. Use Python 3.10+ and a scratch library with compatible metal names and layer purposes. Inspect the layer pairs used in the templates. The mapper changes via names only.
2. Put a JSON file **outside the checkout** in a private directory. Replace every example name below with a valid local standard via definition for the corresponding layer pair. Confirm the bottom and top layers. The script checks identifiers and keys, while the technology database resolves the names during layout evaluation.

```json
{
  "M1_M2": "V12", "M2_M3": "V23", "M3_M4": "V34",
  "M4_M5": "V45", "M5_M6": "V56", "M6_M7": "V67",
  "M7_M8": "V78", "M8_M9": "V89", "M9_AP": "V9TOP"
}
```

3. From the repository root, run the mapper. Use a new output directory.

```sh
python map_vias.py ../private/map.json ../private/mapped
```

4. Start a fresh Virtuoso session from the checkout, replace the library name below and load the mapped files. Use a new session whenever you change mappings to avoid cached helpers. Use only one mapping per session.

```lisp
load("./Install.il")
rfpInstallMapped("MyRfBatch" "../private/mapped")
```

5. Restart Virtuoso and run the mapped checks with a new scratch cell name.

```lisp
load("./Smoke.il")
rfpSmokeMapped("MyRfBatch" "CheckMapped")
```

The reference run reported `RFP_OK 7 mapped cells, 21 geometry checks`. A different technology can change the result. Check via size and layer availability before interpreting a failure. Never commit the mapping, generated local copies or proprietary technology files.
