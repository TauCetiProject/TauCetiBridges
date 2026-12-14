#!/usr/bin/env python3
"""Where Follow goes: the Tau Ceti commit to pin, and at a Mathlib bump the two site datasets the bridges are
computed from.

The commit to pin is the one whose dataset the review site is built from, as the site's scripts/dataset_commit.py
chooses it: the site's pin (data/settings.json `tauceti`) when its dataset is published, otherwise the commit of the
newest published dataset. The site moves its pin *before* it extracts the dataset (two hours and more), and a dataset
its checks stop is never published; scripts/bump.py needs the dataset, and a carry needs a declaration to have the
same hash here as in the dataset the site shows. Follow's first scheduled run after the bump of 2026-12-12 took the
pin itself and stopped at `release not found` (the site published dataset-c7c4564a2d2b four and a half hours later).

At a bump, the old side is the newest published site dataset whose Tau Ceti commit is on the Mathlib pinned here
(not the commit pinned here: Tau Ceti went on moving on the old Mathlib after it, and the site deletes datasets
after `datasets.keep_days` days).

  python3 scripts/pins.py [--pin SHA]     prints lines for $GITHUB_OUTPUT:
      moved=true|false  pin=  here=  old_mathlib=  new_mathlib=  bump=true|false  old_dataset=  toolchain=  old_toolchain=

`--pin` names the Tau Ceti commit instead (its site dataset must be published): to make a run again by hand.
`--bump-from` names a Tau Ceti commit on an older Mathlib (its site dataset published) to take as the one pinned here:
the bump from it is computed again (with newer tools, say) as if it had not been made.
"""
from __future__ import annotations

import argparse
import base64
import json
import re
import subprocess
import sys
from pathlib import Path

SITE = "TauCetiProject/TauCetiReviewSite"
LIBRARY = "TauCetiProject/TauCeti"
TITLE = re.compile(r"\b([0-9a-f]{40})\b")


def datasets(releases: list[dict]) -> list[str]:
    """The commits of the `dataset-<commit12>` releases whose title names the commit, newest first."""
    out = []
    for r in sorted(releases, key=lambda r: r["createdAt"], reverse=True):
        tag = r["tagName"]
        m = TITLE.search(r.get("name") or "")
        if tag.startswith("dataset-") and m and m.group(1).startswith(tag.removeprefix("dataset-")):
            out.append(m.group(1))
    return out


def shown(pin: str, published: list[str]) -> str | None:
    """The commit the site is built from: ``pin`` when its dataset is published, otherwise the newest published."""
    return pin if pin in published else (published[0] if published else None)


def last_on(published: list[str], rev: str, mathlib_of, before: str | None = None) -> str | None:
    """The newest of ``published`` (newest first), after ``before`` in that list when given, whose Tau Ceti commit
    is on Mathlib ``rev``."""
    later = published[published.index(before) + 1:] if before in published else published
    return next((c for c in later if mathlib_of(c) == rev), None)


def gh(*args: str) -> str:
    return subprocess.run(["gh", *args], check=True, capture_output=True, text=True).stdout


def file_at(repo: str, path: str, ref: str) -> str:
    return base64.b64decode(json.loads(gh("api", f"repos/{repo}/contents/{path}?ref={ref}"))["content"]).decode()


def mathlib_in(manifest: str) -> str:
    return next(p["rev"] for p in json.loads(manifest)["packages"] if p["name"] == "mathlib")


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    p.add_argument("--pin")
    p.add_argument("--bump-from")
    a = p.parse_args(argv)
    manifest = json.loads(Path("lake-manifest.json").read_text())
    here = next(x["rev"] for x in manifest["packages"] if x["name"] == "TauCeti")
    old_mathlib = next(x["rev"] for x in manifest["packages"] if x["name"] == "mathlib")
    published = datasets(json.loads(gh("release", "list", "-R", SITE, "--limit", "1000", "--json", "tagName,name,createdAt")))
    if a.bump_from:
        here = next((c for c in published if c.startswith(a.bump_from)), None)
        if here is None:
            print(f"::error::the site has published no dataset of Tau Ceti {a.bump_from}", file=sys.stderr)
            return 1
        old_mathlib = mathlib_in(file_at(LIBRARY, "lake-manifest.json", here))
    if a.pin:
        pin = next((c for c in published if c.startswith(a.pin)), None)
        if pin is None:
            print(f"::error::the site has published no dataset of Tau Ceti {a.pin}", file=sys.stderr)
            return 1
    else:
        site_pin = json.loads(file_at(SITE, "data/settings.json", "main"))["tauceti"]
        pin = shown(site_pin, published)
        if pin is None:
            print("::error::the site has published no dataset", file=sys.stderr)
            return 1
        if pin != site_pin:
            print(f"::notice::the site's pin ({site_pin[:12]}) has no dataset yet: following {pin[:12]}, the newest "
                  "it has published", file=sys.stderr)
    if pin == here:
        print("moved=false")
        return 0
    new_mathlib = mathlib_in(file_at(LIBRARY, "lake-manifest.json", pin))
    out = {"moved": "true", "pin": pin, "here": here, "old_mathlib": old_mathlib, "new_mathlib": new_mathlib,
           "bump": "true" if new_mathlib != old_mathlib else "false",
           "toolchain": file_at(LIBRARY, "lean-toolchain", pin).strip()}
    if new_mathlib != old_mathlib:
        old = last_on(published, old_mathlib, lambda c: mathlib_in(file_at(LIBRARY, "lake-manifest.json", c)), pin)
        if old is None:
            print(f"::error::the site has no dataset of a Tau Ceti commit on Mathlib {old_mathlib[:12]}, pinned here: "
                  "nothing to compute the bridges of the bump from", file=sys.stderr)
            return 1
        out |= {"old_dataset": old, "old_toolchain": file_at(LIBRARY, "lean-toolchain", old).strip()}
    for k, v in out.items():
        print(f"{k}={v}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
