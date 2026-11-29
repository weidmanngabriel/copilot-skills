#!/usr/bin/env python3
"""Copy a local prototype into a new, unique directory; never overwrite."""
import argparse
from pathlib import Path
import re
import shutil
import tempfile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("parent", type=Path, help="Existing, authorized output directory")
    parser.add_argument("--name", default="mockup", help="Short name: letters, digits, hyphens")
    parser.add_argument("--template", choices=["starter", "table", "dialog", "dashboard"], default="starter")
    args = parser.parse_args()
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9-]{0,47}", args.name):
        parser.error("--name must be 1–48 letters, digits or hyphens, starting with a letter or digit")
    if not args.parent.is_dir():
        parser.error("parent must be an existing directory")
    root = Path(__file__).resolve().parents[1]
    templates = {
        "starter": root / "templates/prototype-boilerplate.html",
        "table": root / "examples/html/filterable-table.html",
        "dialog": root / "examples/html/form-dialog.html",
        "dashboard": root / "examples/html/dashboard.html",
    }
    source = templates[args.template]
    vendor = root / "templates/bootstrap"
    markup = source.read_text(encoding="utf-8").replace("../../templates/bootstrap/", "bootstrap/")
    for name in ("bootstrap.min.css", "LICENSE"):
        if not (vendor / name).is_file():
            parser.error(f"missing local asset: {name}")
    destination = Path(tempfile.mkdtemp(prefix=args.name + "-", dir=args.parent.resolve()))
    try:
        (destination / "index.html").write_text(markup, encoding="utf-8")
        (destination / "bootstrap").mkdir()
        for name in ("bootstrap.min.css", "LICENSE"):
            shutil.copyfile(vendor / name, destination / "bootstrap" / name)
    except OSError as error:
        parser.exit(1, f"Setup failed; partial files are isolated in {destination}: {error}\n")
    print(destination / "index.html")


if __name__ == "__main__":
    main()
