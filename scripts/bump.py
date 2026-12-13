#!/usr/bin/env python3
"""The bridges of one Mathlib bump of Tau Ceti: bridge-gen's cone and proof ladder (bridge-gen 0.2.3), with the
changes Tau Ceti needs, 1 to 5 measured on the Coalgebra subtree on 2026-12-08 (README, "Measured"), and 2, 3, 6
and 7 on the whole library's bump of 2026-12-12 (README, "The first bump"):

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
   A proof brought in by a later round can reach a rewritten class too: the roots found blocked are left out after
   every round (`settle`: of the whole library's 5,615 roots, 4,438 in round 1 and 192 in rounds 2 to 6).
3. **Goals that cannot be stated are left out.** A goal is `∀ args, OLD.c args = c args` over the *new* version's
   arguments; when Mathlib reordered or changed them, it does not typecheck, and bridge_import fails the whole
   module. Each goal that does not elaborate is dropped and reported (19 of 41 at 048fffa → 9a422c5: the cokernel
   API's arguments were reordered). They are found by one run of Lean that rebuilds the cone once and tries every
   goal (scripts/Goals.lean.in: 38 s for 1,259 goals), not by a module per goal (40 s each).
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
6. **The cone file in chunks.** `trust-extract bridge-export` (0.18.3) is quadratic in the cone's expression nodes;
   the cone is exported 150 constants at a time and the files merged (`export_cone`): the same file.
7. **A ladder that ends.** scripts/Ladder.lean.in is bridge-gen's ladder with a time limit (`--ladder-minutes`,
   the goals left are open), its results written as they come, the rewrites limited to the bridges a goal's
   declaration mentions, and a restart after a goal Lean dies on (`ladder`).

  python3 scripts/bump.py --old-dataset DIR --new-dataset DIR --old-workspace DIR --new-workspace DIR \\
      --old-extractor BIN --new-extractor BIN --old-rev SHA [--import Mathlib] [--narrow-imports] [--mathlib-bridges DIR] \\
      [--modules TauCetiBridges] [--jobs 4] [--ladder-minutes 150] [--work DIR] [--summary FILE]

`--old-dataset`, `--new-dataset`: the site's datasets of the last Tau Ceti commit on the old Mathlib and of the new
pin (one hash rule). `--old-workspace`: a workspace requiring only Mathlib at the old revision, built from its cache
(bridge_gen.bump.old_workspace). `--new-workspace`: this repository, moved to the new Mathlib, with Mathlib's cache
and TrustAnnotations built. Both extractors must hash by the same rule. It writes <Modules>/From<old7>.{json,lean},
removes the previous module, imports the new one from <Modules>.lean, and writes the summary (`--summary`): roots,
blocked roots with what blocks them, goals dropped for a changed signature, goals proved (and how), goals open
(scripts/summary.py prints it in a few lines). It says what it is doing as it goes. Exit 1 when the module does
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
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

#: The packages whose declarations get bridges: what the library rests on, not the library.
PACKAGES = frozenset({"mathlib", "lean4", "batteries"})
#: The kinds bridge_import rebuilds (trust-extract bridge-closure's kinds).
REBUILDABLE = ("defn", "thm")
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


def reach(x: dict, changed, root: str) -> set[str]:
    """What a root needs rebuilt: the changed constants of the old closure ``x`` it reaches through changed ones."""
    seen, todo = set(), [root]
    while todo:
        n = todo.pop()
        if n in seen or n not in x or not changed(n):
            continue
        seen.add(n)
        todo += x[n]["refs"]
    return seen


def settle(old_side, new_side, rs: list[str], work: Path, max_rounds: int = 60):
    """The cone of the roots that can be bridged, the roots kept, and for each other root the changed constants in
    its reach that bridge_import cannot rebuild (structures, classes, inductive types, opaque constants).

    bridge-gen's rounds (bridge_gen.cone.compute: `bridge-closure` on the old version with the proofs of the
    theorems found so far, `bridge-hashes` on the new one, until no new theorem's proof is needed), with one change:
    **after every round the roots found blocked are left out**, so that their theorems' proofs are not followed.
    Round 1 has no proofs (statements and values only) and already shows most of the blocked roots; a proof brought
    in by a later round can reach a rewritten class too, and blocks its roots then. Without this the cone of the
    whole library's roots at the bump of 2026-12-12 (5,615 roots, 4,438 blocked in round 1) was still growing by
    250 constants a round after 16 rounds, past 38,000. ``*_side`` are bridge_gen.cone.Side."""
    from bridge_gen.cone import Cone, is_tactic
    work.mkdir(parents=True, exist_ok=True)
    keep, blocked, proofs = list(rs), {}, []
    for k in range(1, max_rounds + 1):
        (work / "roots.json").write_text(json.dumps(keep))
        (work / "proofs.json").write_text(json.dumps(proofs))
        old_side.call("bridge-closure", ["--names", str(work / "roots.json"), "--proofs", str(work / "proofs.json"),
                                         "--out", str(work / f"old-{k}.json")])
        x = json.loads((work / f"old-{k}.json").read_text())
        (work / f"names-{k}.json").write_text(json.dumps(sorted(x)))
        new_side.call("bridge-hashes", ["--names", str(work / f"names-{k}.json"), "--out", str(work / f"new-{k}.json")])
        y = json.loads((work / f"new-{k}.json").read_text())

        def changed(n: str) -> bool:
            return not (is_tactic(n) and n in y) and (n not in y or y[n]["hash"] != x[n]["hash"])

        names, still = set(), []
        for r in keep:
            s = reach(x, changed, r)
            bad = sorted(n for n in s if x[n]["kind"] not in REBUILDABLE)
            if bad:
                blocked[r] = bad
            else:
                still.append(r)
                names |= s
        theorems = sorted(n for n in names if x[n]["kind"] == "thm")
        log(f"cone, round {k}: {len(x)} constants in the old closure, {len(names)} to rebuild ({len(theorems)} theorems), "
            f"{len(still)} roots kept, {len(keep) - len(still)} more blocked")
        if len(still) == len(keep) and set(theorems) <= set(proofs):
            return Cone(sorted(names), theorems, k, x), still, blocked
        keep, proofs = still, sorted(set(theorems))
        if not keep:
            return Cone([], [], k, x), [], blocked
    raise RuntimeError(f"the cone did not settle in {max_rounds} rounds")


#: In a cone file's expression node, by its tag, the positions that are indices of earlier expression nodes.
EXPR_CHILDREN = {"app": (1, 2), "lam": (3, 4), "pi": (3, 4), "let": (2, 3, 4), "alias": (1,), "proj": (3,)}
#: The same for a level node.
LEVEL_CHILDREN = {"succ": (1,), "max": (1, 2), "imax": (1, 2)}


def merge_cones(parts: list[dict]) -> dict:
    """One cone file from cone files of disjoint sets of constants of one old version (same namespace, hasher and
    `from`): their levels and expressions in one numbering, each node once, the constants in the parts' order.
    Each part numbers its own nodes from 0, a node referring only to earlier ones."""
    levels, level_of, exprs, expr_of, consts = [], {}, [], {}, []
    for part in parts:
        lmap = []
        for node in part["levels"]:
            node = list(node)
            for k in LEVEL_CHILDREN.get(node[0], ()):
                node[k] = lmap[node[k]]
            key = json.dumps(node, separators=(",", ":"))
            if key not in level_of:
                level_of[key] = len(levels)
                levels.append(node)
            lmap.append(level_of[key])
        emap = []
        for node in part["exprs"]:
            node = list(node)
            if node[0] == "sort":
                node[1] = lmap[node[1]]
            elif node[0] == "const":
                node[2] = [lmap[i] for i in node[2]]
            for k in EXPR_CHILDREN.get(node[0], ()):
                node[k] = emap[node[k]]
            key = json.dumps(node, separators=(",", ":"))
            if key not in expr_of:
                expr_of[key] = len(exprs)
                exprs.append(node)
            emap.append(expr_of[key])
        for c in part["consts"]:
            c = dict(c)
            for k in ("type", "value"):
                if k in c:
                    c[k] = emap[c[k]]
            consts.append(c)
    return {**{k: v for k, v in parts[0].items() if k not in ("levels", "exprs", "consts")},
            "levels": levels, "exprs": exprs, "consts": consts}


def export_cone(old_side, names: list[str], goals: list[str], module: str, library: str, commit: str, out: Path,
                work: Path, chunk: int = 150, jobs: int = 2) -> None:
    """The cone file of ``names`` with ``goals`` marked, as `trust-extract bridge-export` writes it, made
    ``chunk`` constants at a time (``jobs`` runs at once, each importing the old Mathlib: 5 GB) and merged.

    One run for the whole cone takes time quadratic in the cone's size: trust-extract 0.18.3 copies its array of
    expression nodes at every node it adds (`TrustExtractor.Bridge.encExpr`). 100 theorems of 100,000 nodes took 24
    seconds over the import, the 4,569 constants of the bump of 2026-12-12 more than 40 minutes on a fast machine;
    in chunks they take a few seconds each. The nodes shared between chunks are shared again by the merge."""
    work.mkdir(parents=True, exist_ok=True)
    (work / "goals.json").write_text(json.dumps(goals))
    slices = [names[i:i + chunk] for i in range(0, len(names), chunk)]

    def one(k: int) -> dict:
        (work / f"names-{k}.json").write_text(json.dumps(slices[k]))
        old_side.call("bridge-export", ["--names", str(work / f"names-{k}.json"), "--goals", str(work / "goals.json"),
                                        "--namespace", module, "--from-library", library, "--from-commit", commit,
                                        "--out", str(work / f"cone-{k}.json")])
        part = json.loads((work / f"cone-{k}.json").read_text())
        (work / f"cone-{k}.json").unlink()
        return part

    with ThreadPoolExecutor(jobs) as ex:
        parts = list(ex.map(one, range(len(slices))))
    out.write_text(json.dumps(merge_cones(parts), separators=(",", ":")))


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


def unstatable_in_one_run(ws: Path, cone: dict, imports: list[str], work: Path, run=lake_lean) -> dict[str, str] | None:
    """The goals bridge_import cannot state, each with Lean's error, found by one run of Lean
    (scripts/Goals.lean.in: the old versions rebuilt once, then every goal tried). None when that run did not
    give its answer."""
    work.mkdir(parents=True, exist_ok=True)
    marked = [c for c in cone["consts"] if c.get("goal")]
    (work / "cone.json").write_text(json.dumps(with_goals(cone, set())))
    (work / "goals.json").write_text(json.dumps([{"name": c["name"], "kind": c["kind"]} for c in marked]))
    template = (Path(__file__).resolve().parent / "Goals.lean.in").read_text()
    (work / "Goals.lean").write_text(template.replace("{{IMPORTS}}", "\n".join(f"import {m}" for m in imports))
                                     .replace("{{CONE}}", str((work / "cone.json").resolve())))
    out = work / "unstatable.json"
    out.unlink(missing_ok=True)
    env = dict(os.environ, BRIDGE_GOALS=str(work / "goals.json"), BRIDGE_OUT=str(out), BRIDGE_NAMESPACE=cone["namespace"])
    r = run(ws, work / "Goals.lean", env)
    if not out.exists():
        print((r.stdout + r.stderr)[-3000:], file=sys.stderr)
        return None
    return {".".join(map(str, marked[k]["name"])): err for k, err in json.loads(out.read_text())}


def unstatable(ws: Path, cone_file: Path, imports: list[str], work: Path, jobs: int = 4, run=lake_lean) -> dict[str, str]:
    """The goals bridge_import cannot state (an old and a new version of different types), with Lean's first error.
    In one run of Lean (unstatable_in_one_run); should that run fail, all goals in one module, and if that fails
    each goal in a module of its own, ``jobs`` at a time: hours for a thousand goals. Unmarks them in the cone file."""
    from bridge_gen import module as M
    cone = json.loads(cone_file.read_text())
    goals = goal_names(cone)
    found = unstatable_in_one_run(ws, cone, imports, work / "one-run", run)
    if found is not None:
        cone_file.write_text(json.dumps(with_goals(cone, set(goals) - set(found))))
        return found
    print(f"::warning::the goals could not be checked in one run: {len(goals)} goals, one module each", flush=True)

    def attempt(tag: str, keep: set[str]) -> tuple[bool, str]:
        d = work / tag
        d.mkdir(parents=True, exist_ok=True)
        (d / "cone.json").write_text(json.dumps(with_goals(cone, keep)))
        M.write(d / "G.lean", imports, str((d / "cone.json").resolve()), [])
        r = run(ws, d / "G.lean", None)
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


def build(ws: Path, module: str) -> bool:
    r = subprocess.run(["lake", "build", module], cwd=ws, capture_output=True, text=True)
    if r.returncode:
        print(r.stdout[-3000:], r.stderr[-2000:], file=sys.stderr)
    return r.returncode == 0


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
    export_cone(old, c.names, goals, module, "mathlib", a.old_rev, cone_file, work / "export", jobs=min(a.jobs, 2))
    log(f"{cone_rel}: {cone_file.stat().st_size / 1e6:.1f} MB")
    replace_modules(ws, a.modules, short)
    dropped = unstatable(ws, cone_file, imports, work / "goals", a.jobs)
    log(f"{len(dropped)} goals cannot be stated (the declaration's arguments changed)")
    lean_file = ws / f"{a.modules}/From{short}.lean"
    M.write(lean_file, imports, cone_rel, [])
    if not build(ws, module):
        return done(1)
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
    if narrow:
        M.write(lean_file, narrow, cone_rel, proved)
        if build(ws, module):
            summary["imports"] = narrow
            log(f"{module} builds with the {len(narrow)} modules that declare what it uses")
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
    by_ladder = {x["of"]: next(t["rung"] for t in x["attempts"] if t["error"] is None) for x in results if x["theorem"]}
    stated = {x["of"] for x in results}
    crashed = sorted(x["of"] for x in results if x.get("crashed"))
    summary.update(crashed=crashed, module=module, cone=cone_rel, constants=len(c.names), rounds=c.rounds, signature_changed=dropped,
                   not_in_new_version=sorted(set(goal_names(json.loads(cone_file.read_text()))) - stated),
                   proved=by_ladder, ported=sorted(ports), ladder_stopped=untried,
                   open=sorted(x["of"] for x in results if not x["theorem"] and x["of"] not in ports))
    log(f"{module}: {len(by_ladder)} goals proved by the ladder, {len(ports)} with mathlib-bridges' proofs, "
        f"{len(summary['open'])} open, {len(dropped)} dropped (signature changed)")
    return done()


if __name__ == "__main__":
    sys.exit(main())
