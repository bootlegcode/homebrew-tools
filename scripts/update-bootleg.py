#!/usr/bin/env python3
"""Update the Bootleg formula from the CLI repository's latest release JSON."""

import json
from pathlib import Path
import re
import sys

FORMULA = Path(__file__).resolve().parents[1] / "Formula/bootleg.rb"
DOWNLOAD = "https://github.com/bootlegcode/bootleg-cli/releases/download"
ASSETS = ("bootleg-macos-aarch64", "bootleg-macos-x86_64", "bootleg-linux-x86_64-musl")
VERSION = r"(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)"
SHA256 = r"[0-9a-f]{64}"


def update_formula(formula, release):
    tag = release["tag_name"]
    latest = re.fullmatch("v" + VERSION, tag)
    if not latest or release["draft"] or release["prerelease"]:
        raise ValueError(f"Expected a stable release, got {tag!r}")

    current_versions = re.findall(rf'(?m)^ +url "{re.escape(DOWNLOAD)}/v{VERSION}/', formula)
    if len(current_versions) != len(ASSETS) or len(set(current_versions)) != 1:
        raise ValueError("Expected all formula URLs to use the same version")
    current = current_versions[0]
    if tuple(map(int, latest.groups())) <= tuple(map(int, current)):
        return formula

    updated = formula
    previous_tag = "v" + ".".join(current)

    for name in ASSETS:
        url = f"{DOWNLOAD}/{tag}/{name}"
        matches = [asset for asset in release["assets"] if asset["name"] == name]
        if len(matches) != 1:
            raise ValueError(f"Expected exactly one release asset named {name}")
        asset = matches[0]
        digest = re.fullmatch(rf"sha256:({SHA256})", asset.get("digest") or "")
        if asset["state"] != "uploaded" or asset["browser_download_url"] != url or not digest:
            raise ValueError(f"Missing or invalid release metadata for {name}")

        previous_url = re.escape(f"{DOWNLOAD}/{previous_tag}/{name}")
        block = rf'(?m)^( +)url "{previous_url}"\n\1sha256 "{SHA256}"$'
        updated, count = re.subn(
            block, lambda match: f'{match[1]}url "{url}"\n{match[1]}sha256 "{digest[1]}"', updated
        )
        if count != 1:
            raise ValueError(f"Expected exactly one formula URL and checksum for {name}")
    return updated


if __name__ == "__main__":
    formula = FORMULA.read_text(encoding="utf-8")
    try:
        updated = update_formula(formula, json.load(sys.stdin))
    except (KeyError, ValueError) as error:
        sys.exit(f"Cannot update Bootleg formula: {error}")
    if updated != formula:
        FORMULA.write_text(updated, encoding="utf-8")
        print("Updated Formula/bootleg.rb")
    else:
        print("Formula/bootleg.rb is already current")
