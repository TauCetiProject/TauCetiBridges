#!/usr/bin/env python3
"""The bridges of one Mathlib bump of Tau Ceti: bridge-gen's cone and proof ladder (bridge-gen 0.2.3), with the
changes Tau Ceti needs, each measured on the Coalgebra subtree on 2026-12-08 (README, "Measured"):

1. **Roots from meaning, not only from rewrites.** evidence-core's `bridges.roots` lists the upstream declarations
   whose *local* hash changed among those the library's declarations use directly. A dataset of Tau Ceti stops at
   that frontier, so a definition Mathlib rewrote deeper is a root only if some rewritten frontier declaration's cone
   reaches it. Here every frontier declaration whose *meaning* hash changed, under a project declaration stale
   underneath, is a root; the cone descends from it to what was rewritten, and goals_of states a goal for each
   definition on the way. Forward step of the subtree: 14 frontier roots by local hash, 41 rewritten declarations
   underneath the stale declarations.
2. **Blocked roots first.** A root whose cone holds a changed structure, class, inductive type or opaque constant can
   never be bridged: bridge_import rebuilds definitions and theorems only. bridge-gen finds those roots only after
   the cone settled, and with `Distrib` rewritten (mathlib4#46710) the cone of 97 roots had not settled after its 12
   rounds (297 s): each theorem in it brings its proof, which brings more. Round 1 (statements and values, no proofs)
   already shows which roots are blocked (68 of the 97); the cone of the other 29 settled in 6 rounds (112 s).
3. **Goals that cannot be stated are left out.** A goal is `∀ args, OLD.c args = c args` over the *new* version's
   arguments; when Mathlib reordered or changed them, it does not typecheck, and bridge_import fails the whole
   module. Each goal that does not elaborate is dropped and reported (19 of 41 at 048fffa → 9a422c5: the cokernel
   API's arguments were reordered).
4. **Proofs from mathlib-bridges.** For each goal the ladder leaves open, the proof LeanTrustBuilders/mathlib-bridges
   has for a goal on the same declaration, with the namespace renamed, is tried (6 of the 9 left open at
   048fffa → 9a422c5 built).
5. **Imports narrowed, when asked (`--narrow-imports`).** trust-extract --restored imports the bridges module next
   to the whole of Tau Ceti in every part, so a module written with `import Mathlib` fails there whenever Tau Ceti
   declares a name that a Mathlib module it does not import also declares. That happened once
   (`IsNonarchimedean.apply_le_one_of_isIntegral`, 2026-12-08; TauCetiProject/TauCeti#55880 renamed it, and on
   2026-12-11 none of Tau Ceti's 935,481 declarations at 53445a2 shared a name with Mathlib 9a422c5 or what it
   imports). With the flag, once the module builds, its imports become the modules that declare what its declarations
   use (scripts/Imports.lean): 57 for From048fffa. If the module does not build with them, it keeps `import Mathlib`,
   with a warning. Without the flag the module keeps `import Mathlib`.

  python3 scripts/bump.py --old-dataset DIR --new-dataset DIR --old-workspace DIR --new-workspace DIR \\
      --old-extractor BIN --new-extractor BIN --old-rev SHA [--import Mathlib] [--narrow-imports] [--mathlib-bridges DIR] \\
      [--modules TauCetiBridges] [--jobs 4] [--work DIR] [--summary FILE]

`--old-dataset`, `--new-dataset`: the site's datasets of the last Tau Ceti commit on the old Mathlib and of the new
pin (one hash rule). `--old-workspace`: a workspace requiring only Mathlib at the old revision, built from its cache
(bridge_gen.bump.old_workspace). `--new-workspace`: this repository, moved to the new Mathlib, with Mathlib's cache
and TrustAnnotations built. Both extractors must hash by the same rule. It writes <Modules>/From<old7>.{json,lean},
removes the previous module, imports the new one from <Modules>.lean, and writes the summary (`--summary`): roots,
blocked roots with what blocks them, goals dropped for a changed signature, goals proved (and how), goals open.
Exit 1 when the module does not build.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

#: The packages whose declarations get bridges: what the library rests on, not the library.
PACKAGES = frozenset({"mathlib", "lean4", "batteries"})
#: The kinds bridge_import rebuilds (trust-extract bridge-closure's kinds).
REBUILDABLE = ("defn", "thm")
#: Modules of Lean's own implementation: a declaration resting on them is a metaprogram, not mathematics.
LEAN_IMPLEMENTATION = ("Lean.",)


def same_rule(old, new) -> None:
    for k in ("meaning", "local"):
        if old.hasher.get(k) != new.hasher.get(k):
            raise ValueError(f"the datasets are hashed by different rules ({k}: {old.hasher.get(k)}, {new.hasher.get(k)})")


def metaprograms(ds) -> set[int]:
    """The nodes resting on Lean's implementation, by one reverse walk (evidence-core's `is_metaprogram`, for all)."""
    adj = ds.edges("meaning")
    rev: dict[int, list[int]] = {}
    for s, ts in adj.items():
        for t in ts:
            rev.setdefault(t, []).append(s)
    out: set[int] = set()
    todo = [d.id for d in ds.decls if d.module.startswith(LEAN_IMPLEMENTATION)]
    while todo:
        i = todo.pop()
        if i in out:
            continue
        out.add(i)
        todo += rev.get(i, [])
    return out


def roots(old, new, packages=PACKAGES) -> list[str]:
    """The upstream declarations (of ``packages``) whose meaning hash changed between the two datasets, in the old
    meaning closure of a project declaration stale underneath (same local hash, another meaning hash) that is not a
    metaprogram: evidence-core's `bridges.roots` takes those whose *local* hash changed. A declaration gone from the
    new dataset has nothing to bridge to, and is left out. One walk from all of them at once."""
    same_rule(old, new)
    adj, meta = old.edges("meaning"), metaprograms(old)
    todo = []
    for d in old.decls:
        if not d.is_project or d.id in meta:
            continue
        now = new.by_name.get(d.name)
        if now is not None and now.meaning != d.meaning and now.local == d.local:
            todo.append(d.id)
    seen, out = set(todo), set()
    while todo:
        for t in adj.get(todo.pop(), []):
            if t in seen:
                continue
            seen.add(t)
            x = old.decls[t]
            if x.is_project:
                todo.append(t)
            elif x.package in packages and (y := new.by_name.get(x.name)) is not None and y.meaning != x.meaning:
                out.add(x.name)
    return sorted(out)


def blocked_roots(old_side, new_side, rs: list[str], work: Path) -> dict[str, list[str]]:
    """Round 1 of the cone (statements and values, no proofs): each root whose reach through changed constants holds
    one that bridge_import cannot rebuild, with those constants. ``*_side`` are bridge_gen.cone.Side."""
    from bridge_gen.cone import is_tactic
    work.mkdir(parents=True, exist_ok=True)
    (work / "roots.json").write_text(json.dumps(rs))
    (work / "proofs.json").write_text("[]")
    old_side.call("bridge-closure", ["--names", str(work / "roots.json"), "--proofs", str(work / "proofs.json"),
                                     "--out", str(work / "old-1.json")])
    x = json.loads((work / "old-1.json").read_text())
    (work / "names-1.json").write_text(json.dumps(sorted(x)))
    new_side.call("bridge-hashes", ["--names", str(work / "names-1.json"), "--out", str(work / "new-1.json")])
    y = json.loads((work / "new-1.json").read_text())

    def changed(n: str) -> bool:
        return not (is_tactic(n) and n in y) and (n not in y or y[n]["hash"] != x[n]["hash"])

    out = {}
    for r in rs:
        seen, todo = set(), [r]
        while todo:
            n = todo.pop()
            if n in seen or n not in x or not changed(n):
                continue
            seen.add(n)
            todo += x[n]["refs"]
        bad = sorted(n for n in seen if x[n]["kind"] not in REBUILDABLE)
        if bad:
            out[r] = bad
    return out


def goal_names(cone: dict) -> list[str]:
    return [".".join(map(str, c["name"])) for c in cone["consts"] if c.get("goal")]


def with_goals(cone: dict, keep: set[str]) -> dict:
    """The cone file with only the goals in ``keep`` marked (the constants are kept: other goals need them)."""
    out = json.loads(json.dumps(cone))
    for c in out["consts"]:
        if c.get("goal"):
            c["goal"] = ".".join(map(str, c["name"])) in keep
    return out


def lake_lean(ws: Path, file: Path, env: dict | None = None) -> subprocess.CompletedProcess:
    return subprocess.run(["lake", "env", "lean", str(file)], cwd=ws, capture_output=True, text=True, env=env)


def unstatable(ws: Path, cone_file: Path, imports: list[str], work: Path, jobs: int = 4, run=lake_lean) -> dict[str, str]:
    """The goals bridge_import cannot state (an old and a new version of different types), with Lean's first error.
    All goals in one module first; if that fails, each goal in a module of its own, ``jobs`` at a time. Unmarks them
    in the cone file."""
    from bridge_gen import module as M
    cone = json.loads(cone_file.read_text())
    goals = goal_names(cone)

    def attempt(tag: str, keep: set[str]) -> tuple[bool, str]:
        d = work / tag
        d.mkdir(parents=True, exist_ok=True)
        (d / "cone.json").write_text(json.dumps(with_goals(cone, keep)))
        M.write(d / "G.lean", imports, str((d / "cone.json").resolve()), [])
        r = run(ws, d / "G.lean")
        text = (r.stdout + r.stderr).strip()
        return r.returncode == 0, text.split("error:", 1)[-1].strip().splitlines()[0][:200] if r.returncode else ""

    ok, _ = attempt("all", set(goals))
    bad: dict[str, str] = {}
    if not ok:
        with ThreadPoolExecutor(jobs) as ex:
            for g, (fine, err) in zip(goals, ex.map(lambda k: attempt(f"goal-{k}", {goals[k]}), range(len(goals)))):
                if not fine:
                    bad[g] = err
    cone_file.write_text(json.dumps(with_goals(cone, set(goals) - set(bad))))
    return bad


def ported(mathlib_bridges: Path | None, namespace: str, of: str) -> str | None:
    """The `@[bridge]` theorem mathlib-bridges has for the goal on ``of``, if any, with its namespace renamed to
    ``namespace``: the same goal from another old Mathlib, so the proof may or may not still go through."""
    if mathlib_bridges is None:
        return None
    for f in sorted((mathlib_bridges / "MathlibBridges").glob("From*.lean")):
        ns = f"MathlibBridges.{f.stem}"
        m = re.search(rf"(?ms)^@\[bridge\] theorem {re.escape(ns)}\.bridge\.{re.escape(of)}(\.\{{[^}}\n]*\}})? :.*?(?=^@\[bridge|\Z)",
                      f.read_text(encoding="utf-8"))
        if m:
            return m.group(0).replace(ns, namespace).rstrip() + "\n"
    return None


def replace_modules(ws: Path, modules: str, keep: str | None) -> None:
    """Removes every bridges module but ``From<keep>``, and imports that one from the root module (empty when there
    is none: the previous module leads into the old Mathlib and would not build against the new one)."""
    for f in (ws / modules).glob("From*"):
        if keep is None or f.stem != f"From{keep}":
            f.unlink()
    (ws / f"{modules}.lean").write_text(f"import {modules}.From{keep}\n" if keep else "")


def used_modules(ws: Path, module: str, out: Path) -> list[str] | None:
    """The modules that declare what ``module``'s own declarations use (scripts/Imports.lean), or None."""
    script = Path(__file__).resolve().parent / "Imports.lean"
    r = subprocess.run(["lake", "env", "lean", "--run", str(script), module, str(out)], cwd=ws, capture_output=True, text=True)
    if r.returncode:
        print(r.stdout[-2000:], r.stderr[-2000:], file=sys.stderr)
        return None
    return json.loads(out.read_text())


def build(ws: Path, module: str) -> bool:
    r = subprocess.run(["lake", "build", module], cwd=ws, capture_output=True, text=True)
    if r.returncode:
        print(r.stdout[-3000:], r.stderr[-2000:], file=sys.stderr)
    return r.returncode == 0


def main(argv: list[str] | None = None) -> int:
    from bridge_gen import cone as C
    from bridge_gen import module as M
    from bridge_gen.env import Workspace
    from evidence_core.dataset import Dataset
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    for k in ("old-dataset", "new-dataset", "old-workspace", "new-workspace", "old-extractor", "new-extractor", "old-rev"):
        p.add_argument(f"--{k}", required=True)
    p.add_argument("--import", dest="imports", action="append")
    p.add_argument("--narrow-imports", action="store_true")
    p.add_argument("--mathlib-bridges")
    p.add_argument("--modules", default="TauCetiBridges")
    p.add_argument("--jobs", type=int, default=4)
    p.add_argument("--work")
    p.add_argument("--summary")
    a = p.parse_args(argv)
    imports = a.imports or ["Mathlib"]
    work = Path(a.work or tempfile.mkdtemp(prefix="tauceti-bump-")).resolve()
    ws = Path(a.new_workspace).resolve()
    old = C.Side(Workspace(Path(a.old_workspace).resolve(), True), Path(a.old_extractor).resolve(), imports)
    new = C.Side(Workspace(ws, True), Path(a.new_extractor).resolve(), imports)
    summary: dict = {"old": a.old_rev, "module": None}

    def done() -> int:
        if a.summary:
            Path(a.summary).write_text(json.dumps(summary, indent=1) + "\n")
        return 0

    rs = roots(Dataset.load(a.old_dataset), Dataset.load(a.new_dataset))
    summary["roots"] = rs
    if not rs:
        print("nothing to bridge")
        replace_modules(ws, a.modules, None)
        return done()
    blocked = blocked_roots(old, new, rs, work / "round1")
    summary["blocked"] = blocked
    keep = [r for r in rs if r not in blocked]
    print(f"{len(rs)} roots; {len(blocked)} blocked by a changed structure, class or inductive type")
    if not keep:
        replace_modules(ws, a.modules, None)
        return done()
    c = C.compute(old, new, keep, work / "cone", max_rounds=30)
    c, kept, more = C.restrict(c, keep)
    blocked.update(more)
    short = a.old_rev[:7]
    module, cone_rel = f"{a.modules}.From{short}", f"{a.modules}/From{short}.json"
    (ws / a.modules).mkdir(exist_ok=True)
    cone_file = (ws / cone_rel).resolve()
    C.export(old, c, C.goals_of(c, kept), module, "mathlib", a.old_rev, cone_file, work / "cone")
    replace_modules(ws, a.modules, short)
    dropped = unstatable(ws, cone_file, imports, work / "goals", a.jobs)
    lean_file = ws / f"{a.modules}/From{short}.lean"
    M.write(lean_file, imports, cone_rel, [])
    if not build(ws, module):
        return 1
    results = M.ladder(ws, module, M.goal_order(cone_file), work / "ladder")
    proved = [x["theorem"] for x in results if x["theorem"]]
    ports = []
    for x in results:
        q = None if x["theorem"] else ported(Path(a.mathlib_bridges) if a.mathlib_bridges else None, module, x["of"])
        if q is not None:
            M.write(lean_file, imports, cone_rel, proved + [q])
            if build(ws, module):
                proved.append(q)
                ports.append(x["of"])
    M.write(lean_file, imports, cone_rel, proved)
    if not build(ws, module):
        return 1
    narrow = used_modules(ws, module, work / "imports.json") if a.narrow_imports else None
    if narrow:
        M.write(lean_file, narrow, cone_rel, proved)
        if build(ws, module):
            summary["imports"] = narrow
        else:
            print("::warning::the module does not build with the modules it uses alone: it keeps " + ", ".join(imports))
            M.write(lean_file, imports, cone_rel, proved)
            if not build(ws, module):
                return 1
    by_ladder = {x["of"]: next(t["rung"] for t in x["attempts"] if t["error"] is None) for x in results if x["theorem"]}
    stated = {x["of"] for x in results}
    summary.update(module=module, cone=cone_rel, constants=len(c.names), rounds=c.rounds, signature_changed=dropped,
                   not_in_new_version=sorted(set(goal_names(json.loads(cone_file.read_text()))) - stated),
                   proved=by_ladder, ported=sorted(ports),
                   open=sorted(x["of"] for x in results if not x["theorem"] and x["of"] not in ports))
    print(f"{module}: {len(by_ladder)} goals proved by the ladder, {len(ports)} with mathlib-bridges' proofs, "
          f"{len(summary['open'])} open, {len(dropped)} dropped (signature changed)")
    return done()


if __name__ == "__main__":
    sys.exit(main())
