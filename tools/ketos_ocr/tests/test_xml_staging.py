"""Arrow compilation alone cannot detect reordered ALTO elements."""

import subprocess
import unittest
from pathlib import Path
from xml.etree import ElementTree

TOOL_DIR = Path(__file__).resolve().parents[1]


class XmlStagingTest(unittest.TestCase):
    def test_only_image_reference_changes(self):
        for name in ("alto_nested_order.alto", "page_prefixed.page.xml"):
            with self.subTest(annotation=name):
                source = TOOL_DIR / "test-data" / name
                result = subprocess.check_output([
                    "xsltproc", "--nonet", "--stringparam", "filename", "input.png",
                    TOOL_DIR / "rewrite_image_reference.xsl", source,
                ])
                original = source.read_text(encoding="utf-8")
                self.assertEqual(original.count("original.jpg"), 1)
                expected = original.replace("original.jpg", "input.png")
                self.assertEqual(ElementTree.canonicalize(result), ElementTree.canonicalize(expected))
