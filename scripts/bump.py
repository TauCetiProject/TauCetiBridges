#!/usr/bin/env python3
"""The bridges of one Mathlib bump of Tau Ceti: bridge-gen's cone and proof ladder (bridge-gen 0.5.0), with the
changes Tau Ceti needs, 1 to 5 measured on the Coalgebra subtree on 2026-12-08 (README, "Measured"), and 2, 3, 6
and 7 on the whole library's bump of 2026-12-12 (README, "The first bump"). Since 2026-12-14 three of them are
upstream's and are called there: 2 (bridge-gen#1 and #3, in 0.5.0), 3 (annotations#1, on TrustAnnotations' main)
and 6 (extractor#5, trust-extract 0.20.1); and 8, structure bridges, is upstream's too (LeanTrustBuilders/bridge-gen#2):

1. **Roots from meaning, not only from rewrites.** evidence-core's `bridges.roots` lists the upstream declarations
   whose *local* hash changed among those the library's declarations use directly. A dataset of Tau Ceti stops at
   that frontier, so a definition Mathlib rewrote deeper is a root only if some rewritten frontier declaration's cone
   reaches it. Here every frontier declaration whose *meaning* hash changed, under a project declaration stale
   underneath, is a root; the cone descends from it to what was rewritten, and goals_of states a goal for each
   definition on the way. Forward step of the subtree: 14 frontier roots by local hash, 41 rewritten declarations
   underneath the stale declarations.
2. **Blocked roots first** (bridge-gen 0.5.0's `cone.compute`, #1 and #3). A root whose cone holds a changed
   inductive type or opaque constant, or a changed structure other than itself, can never be bridged. With
   `Distrib` rewritten (mathlib4#46710) the cone of 97 roots had not settled after its 12 rounds: each theorem in it
   brings its proof, which brings more. The roots found blocked are left out after every round (of the whole
   library's 5,615 roots at the bump of 2026-12-12, 4,438 in round 1 and 192 in rounds 2 to 6).
3. **Goals that cannot be stated are left out** (TrustAnnotations' `bridge_import`, annotations#1). A goal is
   `∀ args, OLD.c args = c args` over the *new* version's arguments; when Mathlib reordered or changed them, it does
   not typecheck, and bridge_import leaves it out with a warning (`no goal for …`), as it does a structure goal
   whose two versions do not have the same data. bump.py reads those warnings from the module's build
   (`left_out`) for the summary.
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
   with a warning. Without the flag the module keeps `import Mathlib` unless a name does clash: the names its
   imports bring (scripts/Names.lean) are compared with those Tau Ceti declares (the new dataset), and when one is
   in both the imports are narrowed and compared again. That happened at the first bump
   (`HasDerivWithinAt.mem_posTangentConeAt`, which Mathlib a7bad5a declares in
   `Mathlib.Analysis.Calculus.TangentCone.Deriv` and Tau Ceti in `TauCeti.Analysis.Calculus.TangentCone.Basic`: every
   part of the extraction failed with `environment already contains`); the module's 1,142 modules do not bring it.
   A clash left after narrowing stops the run: Tau Ceti has to rename.
6. **The cone file in one run** (trust-extract 0.20.1's `bridge-export`, linear in the cone's expression nodes:
   extractor#5). 0.18.3 took time quadratic in them, and the cone was exported 150 constants at a time and merged;
   a merge of that kind does not know the structures' constructors, which 0.20 exports.
7. **A ladder that ends.** scripts/Ladder.lean.in is bridge-gen's ladder with a time limit (`--ladder-minutes`,
   the goals left are open), its results written as they come, the rewrites limited to the bridges a goal's
   declaration mentions, and a restart after a goal Lean dies on (`ladder`). bridge-gen 0.5.0's ladder (#4) has the
   time limit and keeps what it proved, but neither of the other two.
8. **Structure bridges.** A rewritten structure that is a root, whose two versions have the same data fields
   (`Distrib`, re-bundled by mathlib4#46710), is rebuilt as an inductive type `OLD.S` with its constructor and
   recursor (bridge-gen 0.5.0, TrustAnnotations' main, trust-extract 0.20's `bridge-export`), and its goal, the same
   data with equivalent `Prop` fields, is tried by `bridge_structure`, then each direction by `grind`. A declaration
   resting on it gets its old hash back with the relation `up-to` (`bridge.restored/2`). A structure whose data
   changed gets no goal, and one whose axioms changed (`ConditionallyCompleteLattice`, given one by
   mathlib4#35674: `sSup ∅ = ⊥` where there is a bottom) an unprovable one; what rests on either stays stale.

  python3 scripts/bump.py --old-dataset DIR --new-dataset DIR --old-workspace DIR --new-workspace DIR \\
      --old-extractor BIN --new-extractor BIN --old-rev SHA [--import Mathlib] [--narrow-imports] [--mathlib-bridges DIR] \\
      [--modules TauCetiBridges] [--jobs 4] [--ladder-minutes 150] [--work DIR] [--summary FILE]

`--old-dataset`, `--new-dataset`: the site's datasets of the last Tau Ceti commit on the old Mathlib and of the new
pin (one hash rule). `--old-workspace`: a workspace requiring only Mathlib at the old revision, built from its cache
(bridge_gen.bump.old_workspace). `--new-workspace`: this repository, moved to the new Mathlib, with Mathlib's cache
and TrustAnnotations built. Both extractors must hash by the same rule. It writes <Modules>/From<old7>.{json,lean},
removes the previous module, imports the new one from <Modules>.lean, and writes the summary (`--summary`): roots,
blocked roots with what blocks them, goals dropped for a changed signature (and structures whose data changed),
goals proved (and how), goals open (scripts/summary.py prints it in a few lines). It says what it is doing as it goes. Exit 1 when the module does
not build.
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
import time
from pathlib import Path

#: The packages whose declarations get bridges: what the library rests on, not the library.
PACKAGES = frozenset({"mathlib", "lean4", "batteries"})
#: Modules of Lean's own implementation: a declaration resting on them is a metaprogram, not mathematics.
LEAN_IMPLEMENTATION = ("Lean.",)


_T0 = time.monotonic()


def log(text: str) -> None:
    """A line of progress, with the minutes since the start, written at once: a run stopped by its time limit
    shows where it was (Follow's of 2026-12-13 showed nothing of its five and a half hours)."""
    print(f"[{(time.monotonic() - _T0) / 60:6.1f} min] {text}", flush=True)


def same_extractors(old: Path, new: Path) -> None:
    """Both trust-extract binaries must hash by one rule: a cone compares the two versions' hashes."""
    rules = []
    for x in (old, new):
        r = subprocess.run([str(x), "version"], capture_output=True, text=True)
        m = re.search(r"meaning hash (\S+?),", r.stdout)
        rules.append(m.group(1) if m else None)
    if None in rules or rules[0] != rules[1]:
        raise ValueError(f"the two trust-extract binaries hash by different rules: {rules}")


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


def settle(old_side, new_side, rs: list[str], work: Path, max_rounds: int = 60):
    """The cone of the roots that can be bridged, the roots kept, and for each other root the changed constants in
    its reach that bridge_import cannot rebuild: bridge-gen 0.5.0's rounds (`cone.compute`, which leaves out the
    roots found blocked after every round), then `cone.restrict`. A structure that is a root is rebuildable with its
    constructor and recursor (structure bridges); another changed structure, an inductive type or an opaque constant
    in a root's reach blocks it. ``*_side`` are bridge_gen.cone.Side."""
    from bridge_gen import cone as C
    c = C.compute(old_side, new_side, rs, work, max_rounds)
    c, kept, blocked = C.restrict(c, rs)
    structures = sum(1 for r in kept if c.old.get(r, {}).get("structure"))
    log(f"cone: {c.rounds} rounds, {len(c.names)} constants to rebuild ({len(c.theorems)} theorems), {len(kept)} roots "
        f"kept ({structures} of them structures), {len(blocked)} blocked")
    return c, kept, blocked


def order_by_constructor(cone: dict) -> list[str]:
    """Gives each structure of a cone file, as its `value`, its constructor's type, and returns the structures whose
    constructor mentions cone constants their type does not. TrustAnnotations' `bridge_import` (7f074e7) adds an old
    copy once the cone constants its type and value mention are added, and adds a structure with its constructor at
    once: one whose constructor mentions a cone constant its type does not (`AddSubgroup.FiniteIndex`, whose field is
    about `AddSubgroup.index`) could come first, and the kernel refused its constructor (`unknown constant
    ….OLD.AddSubgroup.index`, Follow's run of 2026-12-14 on the bump of 2026-12-12, 33 structures). It rebuilds an
    inductive type from its type and constructor and reads no value for it, so the value only orders it."""
    names = {".".join(map(str, c["name"])) for c in cone["consts"]}
    mentions: list[frozenset] = []
    kids = {"app": (1, 2), "lam": (3, 4), "pi": (3, 4), "let": (2, 3, 4), "alias": (1,), "proj": (3,)}
    for e in cone["exprs"]:
        here = set()
        if e[0] in ("const", "proj"):
            here.add(".".join(map(str, e[1])))
        for k in kids.get(e[0], ()):
            here |= mentions[e[k]]
        mentions.append(frozenset(here))
    out = []
    for c in cone["consts"]:
        if c.get("kind") != "induct" or "ctor" not in c:
            continue
        name, ctor = ".".join(map(str, c["name"])), ".".join(map(str, c["ctor"]["name"]))
        if (mentions[c["ctor"]["type"]] - mentions[c["type"]] - {name, ctor, name + ".rec"}) & names:
            out.append(name)
        c["value"] = c["ctor"]["type"]
    return sorted(out)


#: A goal bridge_import leaves out, with its warning: `no goal for <name>: <why>` (TrustAnnotations' main).
LEFT_OUT = re.compile(r"no goal for (\S+): (its old and new versions have different types|its old and new versions do not "
                      r"have the same data|it is not in this version)")


def left_out(build_log: str) -> dict[str, str]:
    """The goals bridge_import left out, by declaration, each with why (its warning), from a build's log."""
    return {m.group(1): m.group(2) for m in LEFT_OUT.finditer(build_log)}


def goal_names(cone: dict) -> list[str]:
    return [".".join(map(str, c["name"])) for c in cone["consts"] if c.get("goal")]


def with_goals(cone: dict, keep: set[str]) -> dict:
    """The cone file with only the goals in ``keep`` marked (the constants are kept: other goals need them)."""
    out = json.loads(json.dumps(cone))
    for c in out["consts"]:
        if c.get("goal"):
            c["goal"] = ".".join(map(str, c["name"])) in keep
    return out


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


def clashes(ws: Path, module: str, project: set[str], out: Path) -> dict[str, str] | None:
    """The names ``module`` brings (the constants of every module it imports: scripts/Names.lean) that the library
    declares too, each with the module that brings it; None when that could not be found out. Lean refuses two
    declarations of one name, and the extraction imports ``module`` next to the whole library."""
    script = Path(__file__).resolve().parent / "Names.lean"
    r = subprocess.run(["lake", "env", "lean", "--run", str(script), module, str(out)], cwd=ws, capture_output=True, text=True)
    if r.returncode:
        print(r.stdout[-2000:], r.stderr[-2000:], file=sys.stderr)
        return None
    found = {}
    with out.open(encoding="utf-8") as f:
        for line in f:
            name, _, where = line.rstrip("\n").partition("\t")
            if name in project:
                found[name] = where
    out.unlink()
    return found


def build_log(ws: Path, module: str) -> tuple[bool, str]:
    """Builds ``module``: whether it built, and Lake's output (its warnings among it). On a failure, its errors are
    printed first (the end of Lake's output is mostly linters' warnings)."""
    r = subprocess.run(["lake", "build", module], cwd=ws, capture_output=True, text=True)
    if r.returncode:
        errors = [line for line in (r.stdout + r.stderr).splitlines() if "error" in line][:40]
        print("\n".join(errors), r.stdout[-3000:], r.stderr[-2000:], sep="\n", file=sys.stderr)
    return r.returncode == 0, r.stdout + r.stderr


#: An error Lake reports at a line of a bridges module.
ERROR_AT = re.compile(r"error: \S*?From\w+\.lean:(\d+):\d+:")


def failing(text: str, module_text: str, proved: list[str]) -> set[str]:
    """The bridges of ``proved`` (as written into ``module_text`` by bridge-gen's `module.write`) at whose lines the
    build's log ``text`` reports an error; empty when an error is elsewhere (the header, bridge_import)."""
    spans = []
    for t in proved:
        start = module_text.find(t)
        if start >= 0:
            first = module_text.count("\n", 0, start) + 1
            spans.append((first, first + t.count("\n"), t))
    out = set()
    for m in ERROR_AT.finditer(text):
        line = int(m.group(1))
        hit = next((t for a, b, t in spans if a <= line <= b), None)
        if hit is None:
            return set()
        out.add(hit)
    return out


def narrowed(ws: Path, module: str, lean_file: Path, imports: list[str], cone_rel: str, proved: list[str],
             attempts: int = 4) -> tuple[list[str], list[str]] | None:
    """The bridges that build with ``imports`` (the modules that declare what the module uses), and those that do not.
    A proof found with all of Mathlib imported can need more than its term mentions (a tactic's lemmas, an instance
    found another way): such bridges are dropped, and the module is built again, ``attempts`` times at most. None when
    an error is not at a bridge."""
    keep, lost = list(proved), []
    for _ in range(attempts):
        write_module(lean_file, imports, cone_rel, keep)
        ok, text = build_log(ws, module)
        if ok:
            return keep, lost
        bad = failing(text, lean_file.read_text(), keep)
        if not bad:
            return None
        lost += [t for t in keep if t in bad]
        keep = [t for t in keep if t not in bad]
        log(f"{len(bad)} bridges do not build with the narrowed imports: dropped")
    return None


def write_module(lean_file: Path, imports: list[str], cone_rel: str, proved: list[str]) -> None:
    from bridge_gen import module as M
    M.write(lean_file, imports, cone_rel, proved)


def build(ws: Path, module: str) -> bool:
    return build_log(ws, module)[0]


def lake_lean_live(ws: Path, file: Path, env: dict | None = None) -> subprocess.CompletedProcess:
    """`lake env lean`, its standard error left to the log as it comes (the ladder's progress)."""
    return subprocess.run(["lake", "env", "lean", str(file)], cwd=ws, stdout=subprocess.PIPE, text=True, env=env)


def ladder(ws: Path, module: str, goals: list[dict], work: Path, minutes: float, run=lake_lean_live,
           rebuild=None, restarts: int = 25) -> list[dict]:
    """The proof ladder on ``module``'s goals in ``ws`` (built), lower goals first, for at most ``minutes``
    (scripts/Ladder.lean.in): a result for each goal that is in the new version, with `untried` for those the
    time ran out on.

    Lean can die on a goal (a tactic that overflows the stack, the runner's memory): the results are written as
    they come, so the goal it died on is the first without one. That goal is left open (`crashed`), the bridges
    proved so far are written into the module, which is built again (``rebuild(theorems)``, False if that fails),
    and the ladder goes on from the next goal, at most ``restarts`` times."""
    work.mkdir(parents=True, exist_ok=True)
    template = (Path(__file__).resolve().parent / "Ladder.lean.in").read_text()
    (work / "Ladder.lean").write_text(template.replace("{{MODULE}}", module))
    deadline = time.time() + minutes * 60
    results: list[dict] = []
    todo = list(goals)
    for attempt in range(restarts + 1):
        out = work / f"ladder-{attempt}.jsonl"
        out.unlink(missing_ok=True)
        (work / "goals.json").write_text(json.dumps(todo))
        (work / "proven.json").write_text(json.dumps([[x["bridge"], x["of"], x["old"]] for x in results if x["theorem"]]))
        env = dict(os.environ, BRIDGE_GOALS=str(work / "goals.json"), BRIDGE_OUT=str(out),
                   BRIDGE_PROVEN=str(work / "proven.json"), BRIDGE_SECONDS=str(max(0, int(deadline - time.time()))))
        r = run(ws, work / "Ladder.lean", env)
        if not out.exists():
            raise RuntimeError(f"the ladder did not run:\n{(r.stdout or '')[-3000:]}\n{(r.stderr or '')[-3000:]}")
        got = []
        for line in out.read_text().splitlines():
            try:
                got.append(json.loads(line))
            except ValueError:        # the line Lean was writing when it died
                break
        results += [x for x in got if not x.get("absent")]
        if r.returncode == 0:
            break
        rest = todo[len(got):]          # a line a goal, the goals that are not in this version too
        if not rest:
            break
        died = rest[0]
        print(f"::warning::the ladder died (exit {r.returncode}) after {len(results)} goals, on or after {died['of']}: "
              "left open, and the ladder goes on", flush=True)
        results.append({"goal": died["goal"], "of": died["of"], "old": died["old"], "bridge": died["bridge"],
                        "theorem": None, "attempts": [{"rung": "none", "error": f"Lean died (exit {r.returncode})"}],
                        "crashed": True})
        todo = rest[1:]
        if not todo:
            break
        if attempt == restarts or rebuild is None or not rebuild([x["theorem"] for x in results if x["theorem"]]):
            results += [{"goal": g["goal"], "of": g["of"], "old": g["old"], "bridge": g["bridge"], "theorem": None,
                         "attempts": [], "untried": True} for g in todo]
            break
    return results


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
    p.add_argument("--ladder-minutes", type=float, default=150)
    p.add_argument("--work")
    p.add_argument("--summary")
    a = p.parse_args(argv)
    imports = a.imports or ["Mathlib"]
    work = Path(a.work or tempfile.mkdtemp(prefix="tauceti-bump-")).resolve()
    ws = Path(a.new_workspace).resolve()
    same_extractors(Path(a.old_extractor), Path(a.new_extractor))
    old = C.Side(Workspace(Path(a.old_workspace).resolve(), True), Path(a.old_extractor).resolve(), imports)
    new = C.Side(Workspace(ws, True), Path(a.new_extractor).resolve(), imports)
    summary: dict = {"old": a.old_rev, "module": None}

    def done(code: int = 0) -> int:
        if a.summary:
            Path(a.summary).write_text(json.dumps(summary, indent=1) + "\n")
        return code

    new_dataset = Dataset.load(a.new_dataset)
    project = {d.name for d in new_dataset.decls if d.is_project}
    rs = roots(Dataset.load(a.old_dataset), new_dataset)
    del new_dataset
    summary["roots"] = rs
    log(f"{len(rs)} roots")
    if not rs:
        log("nothing to bridge")
        replace_modules(ws, a.modules, None)
        return done()
    c, kept, blocked = settle(old, new, rs, work / "cone")
    summary["blocked"] = blocked
    log(f"{len(rs)} roots; {len(blocked)} blocked by a changed structure, class or inductive type; {len(kept)} kept")
    if not kept:
        replace_modules(ws, a.modules, None)
        return done()
    short = a.old_rev[:7]
    module, cone_rel = f"{a.modules}.From{short}", f"{a.modules}/From{short}.json"
    (ws / a.modules).mkdir(exist_ok=True)
    cone_file = (ws / cone_rel).resolve()
    goals = C.goals_of(c, kept)
    log(f"the cone: {len(c.names)} constants ({len(c.theorems)} theorems, with their proofs), {len(goals)} goals; writing it")
    (work / "export").mkdir(parents=True, exist_ok=True)
    C.export(old, c, goals, module, "mathlib", a.old_rev, cone_file, work / "export")
    cone = json.loads(cone_file.read_text())
    summary["ordered_by_constructor"] = order_by_constructor(cone)
    cone_file.write_text(json.dumps(cone, separators=(",", ":")))
    log(f"{cone_rel}: {cone_file.stat().st_size / 1e6:.1f} MB; {len(summary['ordered_by_constructor'])} structures "
        "ordered by what their constructor mentions")
    replace_modules(ws, a.modules, short)
    lean_file = ws / f"{a.modules}/From{short}.lean"
    M.write(lean_file, imports, cone_rel, [])
    ok, text = build_log(ws, module)
    if not ok:
        return done(1)
    gone = left_out(text)
    dropped = {n: why for n, why in gone.items() if "different types" in why}
    data_changed = sorted(n for n, why in gone.items() if "same data" in why)
    log(f"{len(dropped)} goals cannot be stated (the declaration's arguments changed); {len(data_changed)} structures "
        "whose data changed have no goal")
    log(f"{module} builds, without bridges yet; the ladder, for at most {a.ladder_minutes:g} minutes")
    order = M.goal_order(cone_file)
    def rebuild(theorems: list[str]) -> bool:
        M.write(lean_file, imports, cone_rel, theorems)
        return build(ws, module)

    results = ladder(ws, module, order, work / "ladder", a.ladder_minutes, rebuild=rebuild)
    proved = [x["theorem"] for x in results if x["theorem"]]
    untried = sum(1 for x in results if x.get("untried"))
    log(f"the ladder proved {len(proved)} of {len(results) - untried} goals tried; {untried} not tried")
    ports = []
    for x in results:
        q = None if x["theorem"] else ported(Path(a.mathlib_bridges) if a.mathlib_bridges else None, module, x["of"])
        if q is not None:
            M.write(lean_file, imports, cone_rel, proved + [q])
            if build(ws, module):
                proved.append(q)
                ports.append(x["of"])
            log(f"mathlib-bridges' proof for {x['of']}: {'builds' if x['of'] in ports else 'does not build'}")
    M.write(lean_file, imports, cone_rel, proved)
    if not build(ws, module):
        return done(1)
    log(f"{module} builds with its {len(proved)} bridges")
    # The module is imported next to the whole of Tau Ceti: no name of Tau Ceti's may come with its imports. When
    # one does (Mathlib declares it in a module Tau Ceti does not import), or when asked, the imports are narrowed
    # to the modules that declare what the module uses.
    clash = clashes(ws, module, project, work / "names.txt")
    if clash is None:
        print("::warning::the names the module's imports bring could not be listed: not compared with Tau Ceti's", flush=True)
    if clash:
        log(f"{len(clash)} names of Tau Ceti's come with {', '.join(imports)}: " +
            ", ".join(f"{n} ({m})" for n, m in sorted(clash.items())[:10]) + "; the imports are narrowed")
    narrow = used_modules(ws, module, work / "imports.json") if a.narrow_imports or clash else None
    lost: list[str] = []
    got = narrowed(ws, module, lean_file, narrow, cone_rel, proved) if narrow else None
    if narrow:
        if got is not None:
            proved, lost = got
            summary["imports"] = narrow
            summary["lost_with_narrowed_imports"] = sorted(x["of"] for x in results if x["theorem"] in set(lost))
            log(f"{module} builds with the {len(narrow)} modules that declare what it uses"
                + (f", without {len(lost)} bridges that need more" if lost else ""))
            if clash:
                clash = clashes(ws, module, project, work / "names.txt")
        else:
            print("::warning::the module does not build with the modules it uses alone: it keeps " + ", ".join(imports), flush=True)
            M.write(lean_file, imports, cone_rel, proved)
            if not build(ws, module):
                return done(1)
    summary["clashes"] = clash or {}
    if clash:
        print("::error::Tau Ceti declares names that the bridges module's imports declare too, so the two cannot be "
              "imported together and no dataset can be extracted: " + ", ".join(f"{n} ({m})" for n, m in sorted(clash.items())[:20])
              + ". Tau Ceti has to rename or remove them.", flush=True)
        return done(1)
    results = [{**x, "theorem": None} if x["theorem"] in set(lost) else x for x in results]
    by_ladder = {x["of"]: next(t["rung"] for t in x["attempts"] if t["error"] is None) for x in results if x["theorem"]}
    stated = {x["of"] for x in results}
    crashed = sorted(x["of"] for x in results if x.get("crashed"))
    structures = sorted(g for g in goals if c.old.get(g, {}).get("structure"))
    summary.update(structures={"goals": structures, "data_changed": data_changed,
                               "proved": sorted(x["of"] for x in results if x["theorem"] and x["of"] in structures)},
                   crashed=crashed, module=module, cone=cone_rel, constants=len(c.names), rounds=c.rounds, signature_changed=dropped,
                   not_in_new_version=sorted(set(goal_names(json.loads(cone_file.read_text()))) - stated),
                   proved=by_ladder, ported=sorted(ports), ladder_stopped=untried,
                   open=sorted(x["of"] for x in results if not x["theorem"] and x["of"] not in ports))
    log(f"{module}: {len(by_ladder)} goals proved by the ladder, {len(ports)} with mathlib-bridges' proofs, "
        f"{len(summary['open'])} open, {len(dropped)} dropped (signature changed)")
    return done()


if __name__ == "__main__":
    sys.exit(main())
