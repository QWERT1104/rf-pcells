"""Repository checks without Cadence. Geometry tests live in Smoke.il."""
import json
from pathlib import Path
import re
import tempfile
import unittest

from map_vias import configure

ROOT = Path(__file__).resolve().parents[1]
MAPPING = json.loads((ROOT / "VIA_MAPPING.md").read_text(encoding="utf8").split(
    chr(96)*3 + "json\n")[1].split(chr(96)*3)[0])


class Distribution(unittest.TestCase):
    def test_coverage(self):
        catalog = (ROOT / "REFERENCE.md").read_text(encoding="utf8")
        install = (ROOT / "Install.il").read_text()
        smoke = (ROOT / "Smoke.il").read_text()
        keys = re.findall(r"^## (\w+)$", catalog, re.MULTILINE)
        self.assertEqual(len(set(keys)), 24)
        for key in keys:
            self.assertIn(f"rfpInstall{key}(libName)", install)
            self.assertIn(f'"RFP_{key}_v1"', smoke)
        for path in ROOT.glob("*.il"):
            code = path.read_text()
            self.assertNotRegex(code, r"\b(exit|system|ddDeleteObj|dbDeleteObject)\s*\(")
            if "pcDefinePCell(" in code:
                self.assertIn(path.name, catalog)
                self.assertIn(path.name, install)

    def test_map_all_templates(self):
        with tempfile.TemporaryDirectory() as temp:
            target = Path(temp) / "mapped"
            self.assertEqual(configure(ROOT, MAPPING, target), 7)
            for path in target.glob("*.il"):
                self.assertNotIn("RFP_MAP_", path.read_text())
            with self.assertRaises(FileExistsError):
                configure(ROOT, MAPPING, target)

    def test_bad_mapping(self):
        with tempfile.TemporaryDirectory() as temp:
            for mapping in ({}, dict(MAPPING, M1_M2='bad"name')):
                target = Path(temp) / "invalid"
                with self.assertRaises(ValueError):
                    configure(ROOT, mapping, target)
                self.assertFalse(target.exists())

    def test_keep_private_copies_outside_checkout(self):
        with self.assertRaises(ValueError):
            configure(ROOT, MAPPING, ROOT / "local-copy")

