"""scripts/pins.py and scripts/summary.py without GitHub: the commit Follow pins, the old side of a bump, and the
summary's counts.

  python3 -m unittest discover -s tests
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "scripts"))
import pins  # noqa: E402
import summary  # noqa: E402

A, B, C, D = ("a" * 40, "b" * 40, "c" * 40, "d" * 40)


def release(commit: str, at: str, tag: str | None = None) -> dict:
    return {"tagName": tag or f"dataset-{commit[:12]}", "name": f"Dataset for Tau Ceti {commit}", "createdAt": at}


class PinsTests(unittest.TestCase):
    RELEASES = [release(A, "2026-12-11T15:49:47Z"), release(C, "2026-12-12T19:44:25Z"), release(B, "2026-12-12T06:53:02Z"),
                release(A, "2026-12-08T19:35:46Z", "rollback-aaaaaaaaaaaa-ltb-meaning-1"),
                {"tagName": "dataset-eeeeeeeeeeee", "name": "no commit named", "createdAt": "2026-12-13T00:00:00Z"}]

    def test_the_published_datasets_newest_first(self):
        self.assertEqual(pins.datasets(self.RELEASES), [C, B, A])

    def test_the_sites_pin_once_its_dataset_is_published_the_newest_dataset_until_then(self):
        published = pins.datasets(self.RELEASES)
        self.assertEqual(pins.shown(B, published), B)
        self.assertEqual(pins.shown(D, published), C)   # the site moved its pin to D and is still extracting it
        self.assertIsNone(pins.shown(D, []))

    def test_the_old_side_is_the_newest_dataset_on_the_old_mathlib_before_the_pin(self):
        mathlib = {A: "old", B: "old", C: "new", D: "new"}.get
        self.assertEqual(pins.last_on([D, C, B, A], "old", mathlib, before=D), B)
        self.assertEqual(pins.last_on([D, C, B, A], "old", mathlib, before=C), B)
        self.assertIsNone(pins.last_on([D, C], "old", mathlib, before=D))


class SummaryTests(unittest.TestCase):
    def test_the_counts_and_what_blocks(self):
        text = summary.render({
            "old": "9a422c5b432b4aff", "module": "TauCetiBridges.From9a422c5", "roots": ["a", "b", "c", "d", "e"],
            "blocked": {"a": ["Order", "Order.mk"], "b": ["Order", "Order.mk", "Top"]}, "constants": 40, "rounds": 3,
            "proved": {"c": "rfl", "d": "rfl"}, "ported": ["e"], "open": ["f"], "signature_changed": {"g": "mismatch"},
            "not_in_new_version": [], "ladder_stopped": 0})
        self.assertIn("roots (upstream declarations whose meaning changed under Tau Ceti's declarations): **5**", text)
        self.assertIn("blocked by a rewritten structure, class or inductive type: **2**", text)
        self.assertIn("**4** stated; **3 proved** (2 by the ladder, 1 with mathlib-bridges' proofs), **1 open**; 1 not stated", text)
        self.assertIn("- `Order`: 2\n- `Top`: 1", text)
        self.assertNotIn("Order.mk", text)

    def test_nothing_to_bridge(self):
        text = summary.render({"old": "9a422c5", "module": None, "roots": []})
        self.assertIn("**0**", text)
        self.assertNotIn("goals", text)


if __name__ == "__main__":
    unittest.main()
