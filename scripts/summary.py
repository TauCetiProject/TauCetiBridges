#!/usr/bin/env python3
"""What scripts/bump.py did, from its summary file, in a few lines of Markdown: the counts, what blocks most roots,
and the first open goals. The file itself lists every root and goal (thousands at a bump of the whole library).

  python3 scripts/summary.py summary.json [--top 15]
"""
from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from pathlib import Path


def blockers(blocked: dict[str, list[str]]) -> Counter:
    """How many roots each rewritten structure, class or inductive type blocks (constructors left out: a
    structure's `mk` is rewritten with it)."""
    kinds = {n for bad in blocked.values() for n in bad}
    return Counter(n for bad in blocked.values() for n in bad
                   if not (n.rsplit(".", 1)[-1] in ("mk", "intro") and n.rsplit(".", 1)[0] in kinds))


def render(s: dict, top: int = 15) -> str:
    roots, blocked = s.get("roots", []), s.get("blocked", {})
    lines = [f"Bridges from Mathlib `{s.get('old', '')[:12]}`: module `{s.get('module')}`", ""]
    lines.append(f"- roots (upstream declarations whose meaning changed under Tau Ceti's declarations): **{len(roots)}**")
    lines.append(f"- blocked by a rewritten structure, class or inductive type: **{len(blocked)}**")
    if s.get("module"):
        proved, ported, open_ = s.get("proved", {}), s.get("ported", []), s.get("open", [])
        dropped, absent = s.get("signature_changed", {}), s.get("not_in_new_version", [])
        lines.append(f"- cone: {s.get('constants')} constants rebuilt, settled in {s.get('rounds')} rounds")
        lines.append(f"- goals: **{len(proved) + len(ported) + len(open_)}** stated; **{len(proved) + len(ported)} proved** "
                     f"({len(proved)} by the ladder, {len(ported)} with mathlib-bridges' proofs), **{len(open_)} open**; "
                     f"{len(dropped)} not stated (arguments changed), {len(absent)} not in the new version")
        st = s.get("structures") or {}
        if st.get("goals") or st.get("data_changed"):
            lines.append(f"- structure goals (same data, equivalent `Prop` fields; carries `up-to`): **{len(st.get('goals', []))}** "
                         f"roots, **{len(st.get('proved', []))} proved**; {len(st.get('data_changed', []))} without a goal "
                         "(their data changed)")
        if s.get("constructor_first"):
            lines.append(f"- structure roots left out because their constructor needs other cone constants (bridge_import "
                         f"would add them first): {len(s['constructor_first'])}")
        if s.get("imports"):
            lines.append(f"- imports: the {len(s['imports'])} modules that declare what the module uses, not all of Mathlib")
        if s.get("ladder_stopped"):
            lines.append(f"- the ladder stopped at its time limit: {s['ladder_stopped']} goals were not tried, and are open")
        rungs = Counter(proved.values())
        if rungs:
            lines.append("- proved by: " + "; ".join(f"{k} ({v})" for k, v in rungs.most_common()))
        if open_:
            lines.append(f"- open, the first {min(top, len(open_))}: " + ", ".join(f"`{n}`" for n in open_[:top]))
    if blocked:
        lines += ["", "What blocks the most roots:", ""]
        lines += [f"- `{n}`: {k}" for n, k in blockers(blocked).most_common(top)]
    return "\n".join(lines) + "\n"


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    p.add_argument("summary")
    p.add_argument("--top", type=int, default=15)
    a = p.parse_args(argv)
    sys.stdout.write(render(json.loads(Path(a.summary).read_text()), a.top))
    return 0


if __name__ == "__main__":
    sys.exit(main())
