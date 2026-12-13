"""scripts/bump.py without Lean: roots from two small datasets, blocked roots from a fake round 1, the goals that
cannot be stated with a fake Lean, and proofs taken from a mathlib-bridges-like module.

  python3 -m unittest discover -s tests
"""
import contextlib
import io
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from array import array
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "scripts"))
import bump  # noqa: E402

from evidence_core.dataset import Dataset  # noqa: E402

HASHER = {"meaning": "ltb-meaning/2", "local": "ltb-local/4", "content": "ltb-content/1"}


def dataset(root: Path, nodes: list[tuple], edges: list[tuple[str, str]]) -> Dataset:
    """A dataset (S2) of ``nodes`` (name, scope, package, module, meaning, local) and meaning ``edges``."""
    root.mkdir(parents=True)
    ids = {n[0]: i for i, n in enumerate(nodes)}
    with (root / "decls.jsonl").open("w") as f:
        for i, (name, scope, package, module, meaning, local) in enumerate(nodes):
            f.write(json.dumps({"id": i, "name": name, "scope": scope, "package": package, "module": module,
                                "kind": "definition", "hashes": {"meaning": meaning, "local": local}}) + "\n")
    (root / "edges").mkdir()
    a = array("i", [x for s, t in edges for x in (ids[s], ids[t])])
    (root / "edges" / "meaning.bin").write_bytes(a.tobytes())
    (root / "meta.json").write_text(json.dumps({
        "spec": "ltb-dataset/2", "hasher": HASHER, "library": {"commit": root.name, "repo": "test/x"},
        "edges": [{"name": "meaning", "format": "i32le-pairs", "file": "edges/meaning.bin", "count": len(edges)}]}))
    return Dataset.load(root)


class Tmp(unittest.TestCase):
    def setUp(self):
        # bump.py's progress, and its `::warning::` lines, are for a run's log, not for the tests'
        out = contextlib.redirect_stdout(io.StringIO())
        out.__enter__()
        self.addCleanup(out.__exit__, None, None, None)
        self.tmp = Path(tempfile.mkdtemp(prefix="bump-test-"))
        self.addCleanup(shutil.rmtree, self.tmp, ignore_errors=True)


class RootsTests(Tmp):
    def test_roots_are_the_frontier_declarations_whose_meaning_changed(self):
        # P rests on Module (its meaning changed: something under it was rewritten, not Module itself) and on Nat.add
        # (unchanged); Q was rewritten itself (stale, not stale underneath); M rests on Lean's implementation.
        old = dataset(self.tmp / "old", [
            ("P", "project", "TauCeti", "TauCeti.A", "p1", "lp"), ("Q", "project", "TauCeti", "TauCeti.A", "q1", "lq"),
            ("M", "project", "TauCeti", "TauCeti.B", "m1", "lm"), ("Module", "upstream", "mathlib", "Mathlib.X", "mod1", "lmod"),
            ("Nat.add", "upstream", "lean4", "Init.Nat", "n1", "ln"), ("Ring", "upstream", "mathlib", "Mathlib.Y", "r1", "lr"),
            ("Lean.Elab.x", "upstream", "lean4", "Lean.Elab", "e1", "le")],
            [("P", "Module"), ("P", "Nat.add"), ("Q", "Ring"), ("M", "Lean.Elab.x"), ("M", "Module")])
        new = dataset(self.tmp / "new", [
            ("P", "project", "TauCeti", "TauCeti.A", "p2", "lp"), ("Q", "project", "TauCeti", "TauCeti.A", "q2", "lq2"),
            ("M", "project", "TauCeti", "TauCeti.B", "m2", "lm"), ("Module", "upstream", "mathlib", "Mathlib.X", "mod2", "lmod"),
            ("Nat.add", "upstream", "lean4", "Init.Nat", "n1", "ln"), ("Ring", "upstream", "mathlib", "Mathlib.Y", "r2", "lr"),
            ("Lean.Elab.x", "upstream", "lean4", "Lean.Elab", "e2", "le2")], [])
        # Module: its local hash is the same, so evidence-core's bridges.roots would leave it out.
        self.assertEqual(bump.roots(old, new), ["Module"])

    def test_two_hash_rules_are_refused(self):
        old = dataset(self.tmp / "old", [("P", "project", "T", "T.A", "a", "b")], [])
        new = dataset(self.tmp / "new", [("P", "project", "T", "T.A", "a", "b")], [])
        new.meta["hasher"] = {**HASHER, "meaning": "ltb-meaning/1"}
        with self.assertRaises(ValueError):
            bump.roots(old, new)


class FakeSide:
    """bridge-closure and bridge-hashes as trust-extract writes them, from fixed answers."""

    def __init__(self, answer: dict):
        self.answer = answer

    def call(self, sub: str, args: list[str]) -> None:
        Path(args[args.index("--out") + 1]).write_text(json.dumps(self.answer))


class BlockedTests(Tmp):
    def test_a_root_whose_cone_holds_a_changed_class_is_blocked(self):
        old = FakeSide({
            "Semiring.foo": {"kind": "defn", "hash": "a1", "refs": ["Semiring"]},
            "Semiring": {"kind": "induct", "hash": "s1", "refs": ["Distrib"]},
            "Distrib": {"kind": "induct", "hash": "d1", "refs": []},
            "WithTop.lattice": {"kind": "defn", "hash": "w1", "refs": ["WithTop.sup"]},
            "WithTop.sup": {"kind": "defn", "hash": "u1", "refs": ["Nat"]},
            "Nat": {"kind": "induct", "hash": "n1", "refs": []},
            "Foo._autoParam": {"kind": "defn", "hash": "t1", "refs": []}})
        new = FakeSide({
            "Semiring.foo": {"kind": "defn", "hash": "a2"}, "Semiring": {"kind": "induct", "hash": "s2"},
            "Distrib": {"kind": "induct", "hash": "d2"}, "WithTop.lattice": {"kind": "defn", "hash": "w2"},
            "WithTop.sup": {"kind": "defn", "hash": "u2"}, "Nat": {"kind": "induct", "hash": "n1"},
            "Foo._autoParam": {"kind": "defn", "hash": "t2"}})
        cone, kept, blocked = bump.settle(old, new, ["Semiring.foo", "WithTop.lattice"], self.tmp)
        # An unchanged inductive type (Nat) under a changed definition blocks nothing.
        self.assertEqual(blocked, {"Semiring.foo": ["Distrib", "Semiring"]})
        self.assertEqual(kept, ["WithTop.lattice"])
        # The blocked root is left out of the next round, and the cone is the kept root's.
        self.assertEqual(json.loads((self.tmp / "roots.json").read_text()), ["WithTop.lattice"])
        self.assertEqual((cone.names, cone.theorems, cone.rounds), (["WithTop.lattice", "WithTop.sup"], [], 2))

    def test_a_root_blocked_through_a_proof_goes_in_the_round_that_brings_the_proof(self):
        class Old:
            """bridge-closure: a theorem's references through its proof only when the proof is asked for."""
            def call(self, sub, args):
                proofs = json.loads(Path(args[args.index("--proofs") + 1]).read_text())
                roots = json.loads(Path(args[args.index("--names") + 1]).read_text())
                x = {"A": {"kind": "defn", "hash": "a1", "refs": ["A.lemma"]},
                     "A.lemma": {"kind": "thm", "hash": "l1", "refs": ["Order"] if "A.lemma" in proofs else []},
                     "Order": {"kind": "induct", "hash": "o1", "refs": []},
                     "B": {"kind": "defn", "hash": "b1", "refs": ["B.lemma"]},
                     "B.lemma": {"kind": "thm", "hash": "m1", "refs": []}}
                Path(args[args.index("--out") + 1]).write_text(json.dumps(
                    {k: v for k, v in x.items() if k[0] in {r[0] for r in roots} or k == "Order"}))
        new = FakeSide({"A": {"hash": "a2"}, "A.lemma": {"hash": "l2"}, "Order": {"hash": "o2"}, "B": {"hash": "b2"},
                        "B.lemma": {"hash": "m2"}})
        cone, kept, blocked = bump.settle(Old(), new, ["A", "B"], self.tmp)
        self.assertEqual((kept, blocked), (["B"], {"A": ["Order"]}))
        self.assertEqual((cone.names, cone.theorems, cone.rounds), (["B", "B.lemma"], ["B.lemma"], 3))


class UnstatableTests(Tmp):
    def cone(self) -> Path:
        f = self.tmp / "cone.json"
        f.write_text(json.dumps({"namespace": "T.FromX", "consts": [
            {"name": ["CategoryTheory", "cokernel"], "kind": "defn", "goal": True},
            {"name": ["WithTop", "lattice"], "kind": "defn", "goal": True},
            {"name": ["WithTop", "sup"], "kind": "defn", "goal": False}]}))
        return f

    @staticmethod
    def fake_lean(ws: Path, file: Path, env=None):
        """Lean, as far as bridge_import goes: a goal on `cokernel` does not typecheck. (The one run that tries
        every goal, scripts/Goals.lean.in, gives no answer here: each goal is then tried in a module of its own.)"""
        cone = json.loads((file.parent / "cone.json").read_text())
        bad = any(c.get("goal") and c["name"][-1] == "cokernel" for c in cone["consts"])
        return subprocess.CompletedProcess([], 1 if bad else 0, "", "G.lean:7:0: error: Application type mismatch\n" if bad else "")

    def test_a_goal_that_does_not_typecheck_is_dropped_and_the_others_kept(self):
        f = self.cone()
        bad = bump.unstatable(self.tmp, f, ["Mathlib"], self.tmp / "work", jobs=2, run=self.fake_lean)
        self.assertEqual(list(bad), ["CategoryTheory.cokernel"])
        self.assertEqual(bad["CategoryTheory.cokernel"], "Application type mismatch")
        self.assertEqual(bump.goal_names(json.loads(f.read_text())), ["WithTop.lattice"])

    def test_when_every_goal_can_be_stated_one_module_suffices(self):
        f = self.cone()
        calls = []

        def lean(ws, file, env=None):
            calls.append(file.name)
            return subprocess.CompletedProcess([], 0, "", "")

        self.assertEqual(bump.unstatable(self.tmp, f, ["Mathlib"], self.tmp / "work", run=lean), {})
        self.assertEqual(calls, ["Goals.lean", "G.lean"])

    def test_one_run_of_lean_names_the_goals_that_cannot_be_stated(self):
        f = self.cone()
        calls = []

        def lean(ws, file, env=None):
            """scripts/Goals.lean.in: the cone with no goal marked, the goals apart, the answer by index."""
            calls.append(file.name)
            self.assertIn('bridge_import "' + str(file.parent / "cone.json") + '"', file.read_text())
            self.assertIn("import Mathlib\nimport TrustAnnotations", file.read_text())
            self.assertEqual(bump.goal_names(json.loads((file.parent / "cone.json").read_text())), [])
            goals = json.loads(Path(env["BRIDGE_GOALS"]).read_text())
            self.assertEqual([g["name"] for g in goals], [["CategoryTheory", "cokernel"], ["WithTop", "lattice"]])
            self.assertEqual(env["BRIDGE_NAMESPACE"], "T.FromX")
            Path(env["BRIDGE_OUT"]).write_text(json.dumps([[0, "Application type mismatch"]]))
            return subprocess.CompletedProcess([], 0, "", "")

        bad = bump.unstatable(self.tmp, f, ["Mathlib"], self.tmp / "work", run=lean)
        self.assertEqual(bad, {"CategoryTheory.cokernel": "Application type mismatch"})
        self.assertEqual(calls, ["Goals.lean"])
        self.assertEqual(bump.goal_names(json.loads(f.read_text())), ["WithTop.lattice"])


class LadderTests(Tmp):
    GOALS = [{"goal": f"N.goal.{n}", "old": f"N.OLD.{n}", "of": n, "bridge": f"N.bridge.{n}"} for n in "abcde"]

    @staticmethod
    def result(g: dict, theorem: str | None, **more) -> dict:
        return {**g, "theorem": theorem, "attempts": [{"rung": "rfl", "error": None if theorem else "no"}], **more}

    def test_when_lean_dies_on_a_goal_it_is_left_open_and_the_ladder_goes_on_from_the_next(self):
        runs, rebuilt = [], []

        def lean(ws, file, env=None):
            """Proves a, says nothing of b (not in this version), dies on c; run again, proves d and leaves e open."""
            todo = json.loads(Path(env["BRIDGE_GOALS"]).read_text())
            runs.append(([g["of"] for g in todo], json.loads(Path(env["BRIDGE_PROVEN"]).read_text())))
            if len(runs) == 1:
                Path(env["BRIDGE_OUT"]).write_text(json.dumps(self.result(todo[0], "theorem a")) + "\n"
                                                  + '{"of": "b", "absent": true}\n{"goal": "N.go')
                return subprocess.CompletedProcess([], 139, "", None)
            Path(env["BRIDGE_OUT"]).write_text(json.dumps(self.result(todo[0], "theorem d")) + "\n"
                                              + json.dumps(self.result(todo[1], None)) + "\n")
            return subprocess.CompletedProcess([], 0, "", None)

        got = bump.ladder(self.tmp, "N", self.GOALS, self.tmp / "work", 10, run=lean,
                          rebuild=lambda theorems: rebuilt.append(list(theorems)) or True)
        self.assertEqual(runs, [(["a", "b", "c", "d", "e"], []), (["d", "e"], [["N.bridge.a", "a", "N.OLD.a"]])])
        self.assertEqual(rebuilt, [["theorem a"]])
        self.assertEqual([(x["of"], x["theorem"], bool(x.get("crashed"))) for x in got],
                         [("a", "theorem a", False), ("c", None, True), ("d", "theorem d", False), ("e", None, False)])

    def test_a_ladder_that_cannot_go_on_leaves_the_rest_untried(self):
        def lean(ws, file, env=None):
            Path(env["BRIDGE_OUT"]).write_text("")
            return subprocess.CompletedProcess([], 137, "", None)

        got = bump.ladder(self.tmp, "N", self.GOALS[:3], self.tmp / "work", 10, run=lean, rebuild=lambda theorems: False)
        self.assertEqual([(x["of"], bool(x.get("crashed")), bool(x.get("untried"))) for x in got],
                         [("a", True, False), ("b", False, True), ("c", False, True)])


class ModulesTests(Tmp):
    def test_the_previous_module_goes_and_the_root_imports_the_new_one(self):
        (self.tmp / "TauCetiBridges").mkdir()
        for f in ("From048fffa.json", "From048fffa.lean", "From9a422c5.json", "From9a422c5.lean"):
            (self.tmp / "TauCetiBridges" / f).write_text("")
        bump.replace_modules(self.tmp, "TauCetiBridges", "9a422c5")
        self.assertEqual(sorted(p.name for p in (self.tmp / "TauCetiBridges").iterdir()), ["From9a422c5.json", "From9a422c5.lean"])
        self.assertEqual((self.tmp / "TauCetiBridges.lean").read_text(), "import TauCetiBridges.From9a422c5\n")
        bump.replace_modules(self.tmp, "TauCetiBridges", None)  # nothing to bridge at this bump
        self.assertEqual(list((self.tmp / "TauCetiBridges").iterdir()), [])
        self.assertEqual((self.tmp / "TauCetiBridges.lean").read_text(), "")


class PortedTests(Tmp):
    def test_the_proof_of_the_same_goal_with_the_namespace_renamed(self):
        (self.tmp / "MathlibBridges").mkdir()
        (self.tmp / "MathlibBridges" / "Fromfc4f59e.lean").write_text(
            "bridge_import \"MathlibBridges/Fromfc4f59e.json\"\n\n"
            "@[bridge] theorem MathlibBridges.Fromfc4f59e.bridge.WellFounded.fixF.{u, v} :\n"
            "    _root_.MathlibBridges.Fromfc4f59e.goal.WellFounded.fixF.{u, v} := by\n  rfl\n\n"
            "@[bridge] theorem MathlibBridges.Fromfc4f59e.bridge.WellFounded.fix.{u, v} :\n"
            "    _root_.MathlibBridges.Fromfc4f59e.goal.WellFounded.fix.{u, v} := by\n"
            "  exact _root_.MathlibBridges.Fromfc4f59e.bridge.WellFounded.fixF _ _\n")
        q = bump.ported(self.tmp, "TauCetiBridges.From048fffa", "WellFounded.fix")
        self.assertTrue(q.startswith("@[bridge] theorem TauCetiBridges.From048fffa.bridge.WellFounded.fix.{u, v} :"))
        self.assertIn("_root_.TauCetiBridges.From048fffa.bridge.WellFounded.fixF _ _", q)
        self.assertNotIn("MathlibBridges", q)
        self.assertIn("bridge.WellFounded.fixF.{u, v} :", bump.ported(self.tmp, "N", "WellFounded.fixF"))
        self.assertIsNone(bump.ported(self.tmp, "N", "Nat.multichoose"))
        self.assertIsNone(bump.ported(None, "N", "WellFounded.fix"))


if __name__ == "__main__":
    unittest.main()
