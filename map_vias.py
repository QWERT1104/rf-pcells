"""Prepare private, technology-mapped copies of the optional RF PCells."""
import argparse
import json
from pathlib import Path
import re

TOKEN = re.compile(r"RFP_MAP_(M[1-9]_(?:M[1-9]|AP))")


def configure(source, mapping, destination):
    """Only accept plain via names. Refuse incomplete maps and existing paths."""
    templates = {}
    required = set()
    for path in source.glob("*.il"):
        text = path.read_text(encoding="ascii")
        if TOKEN.search(text):
            templates[path.name] = text
            required.update(TOKEN.findall(text))
    if not templates or set(mapping) != required:
        raise ValueError("Expected exactly these via keys: " + ", ".join(sorted(required)))
    if any(not isinstance(name, str) or not re.fullmatch(r"[A-Za-z0-9_.+-]+", name)
           for name in mapping.values()):
        raise ValueError("Use plain via identifiers in the mapping")
    if destination.resolve().is_relative_to(source.resolve()):
        raise ValueError("Choose a private directory outside this checkout")
    destination.mkdir(mode=0o700, exist_ok=False)
    for name, text in templates.items():
        mapped = TOKEN.sub(lambda m: mapping[m[1]], text)
        (destination / name).write_text(mapped, encoding="ascii")
    return len(templates)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mapping", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    names = json.loads(args.mapping.read_text(encoding="utf-8"))
    print("Mapped", configure(Path(__file__).parent, names, args.destination), "cells")

