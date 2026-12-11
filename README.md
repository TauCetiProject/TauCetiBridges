# Tau Ceti bridges

Bridges between the old and the new versions of the Mathlib definitions that Tau Ceti's Mathlib bumps rewrite, and
the dataset by which the [Tau Ceti review site](https://github.com/TauCetiProject/TauCetiReviewSite) is to carry
reviews across a bump.

**Status (2026-12-11): live.** The review site takes carries (TauCetiReviewSite#1289): its carries workflow reads the
latest dataset published here every six hours and after each of its own datasets, and writes as the GitHub App
`tauceti-carrier`. Here, Follow runs every six hours, Build runs on every push to main and publishes, and Merge runs
after each Build. Two things are not set up, and are the owner's to create (Secrets and variables, below): the token
that lets Build tell the site at once, and the bridges bot. Without the bot, Follow lands its own branch once its
Build passes, and people merge contributed bridges. Today's module carries nothing (below); the first module that
can is the one Follow makes at Tau Ceti's next Mathlib bump.

## What it does

When Mathlib rewrites a definition, every declaration resting on it gets a new meaning hash though its own text did
not change, and every review of it reads "what it rests on has changed". A **bridge** is a Lean theorem that the old
version of a rewritten definition, rebuilt from its old kernel terms inside the new Mathlib (TrustAnnotations'
`bridge_import` of a *cone* file), equals the new one (`@[bridge]`). This repository holds the bridges of the Mathlib
bump into the Mathlib Tau Ceti pins, next to Tau Ceti itself, and its dataset gives each declaration resting on a
bridged definition its meaning hash with the bridged definitions keeping their old hashes (the facet
`bridge.restored`, `trust-extract --restored`). When that is a review's hash, the declaration differs from the
version reviewed only where bridges prove the two versions equal, and the site's carrier can carry the review (S3's
`carry`, relation `defeq` when all those bridges are definitional, `eq` otherwise).

It is [LeanTrustBuilders/mathlib-bridges](https://github.com/LeanTrustBuilders/mathlib-bridges) and
[LeanMachineLearning/bridges](https://github.com/LeanMachineLearning/bridges) in one repository: mathlib-bridges holds
the bridges into the Mathlib LeanMachineLearning pins, and Tau Ceti moves to a newer Mathlib every week or so.

## Measured (2026-12-08, on one subtree)

On `TauCeti.Algebra.Coalgebra` and everything it imports from Tau Ceti (650 modules, 12,244 declarations at the pin),
with bridge-gen 0.2.3, TrustAnnotations c332694/a43659d, trust-extract 0.16.0 (Lean 4.36.0-rc2) and 0.18.2 (4.37.0-rc1,
-rc2), evidence-core 0.20.0, evidence-store 0.11.0, and a copy of the site's store re-keyed under `ltb-meaning/2`:

- **Forward, Mathlib 9a422c5 → e47bb543** (TauCetiProject/TauCeti#54880): 2,474 declarations go stale underneath.
  **921 of them (37%) get back their old hash, all through definitional bridges.** 1,479 rest on a class Mathlib
  rewrote (`ConditionallyCompleteLattice` and its linear orders, mathlib4#35674; `PresheafedSpace.Hom`,
  `LocallyRingedSpace`), 68 on a definition whose arguments changed or that is gone, 6 on a Tau Ceti rewrite. Of 24
  goals, 4 could not be stated (arguments changed), 3 were absent in the new version, the other 17 were all proved by
  `rfl`. With one synthetic acceptance per declaration, evidence-store's carrier added 921 carries and its check
  passed them; it refused them under another author, and a dataset the store does not list.
- **Backward, Mathlib 048fffa → 9a422c5** (the 455 reviews made at Tau Ceti 0642eae that are stale underneath at the
  pin): **0 carried.** Every one rests on `Distrib`, `NonUnitalNonAssocSemiring` and `Semiring`, which mathlib4#46710
  re-bundled (`Distrib` now extends `LeftDistribClass` and `RightDistribClass`): classes, which no bridge can state
  equal. On the whole site, 28,392 of the 32,013 reviews stale underneath (88.7%) rest on `Distrib`. No backward
  rescue is planned.
- Cost on the subtree: roots, cone, goal checks and ladder in about 3 minutes; the extraction with `--restored` 61 s
  against 47 s without (+30%), peak memory +6%.

The module in `TauCetiBridges/` now, `From048fffa`, is that backward step's: bridges from Mathlib 048fffa into the
pinned 9a422c5, for the subtree's roots. It carries nothing (the reviews it would serve are keyed by the old hash rule,
and rest on `Distrib`); it is here so that Build runs end to end at the pin. Its cone has 118 constants; of 41 goals,
19 cannot be stated and were dropped, 13 were proved by the ladder, 6 by proofs taken from mathlib-bridges (below),
and 3 are open (`List.utf8Encode`, `Nat.multichoose`, `Nat.multichoose._unary`). The forward step's module, computed
on the subtree, is in `experiment/`. The first module for the whole library is made by follow.yml at the next bump.

## Verified and not

Verified:
- `TauCetiBridges.From048fffa` builds at Mathlib 9a422c5 (Lean 4.37.0-rc1), with `import Mathlib` and with the 57
  modules that declare what it uses (below), locally on 2026-12-08; on GitHub it built with `import Mathlib`, and
  `bridge-gen axioms` found all 19 of its bridges on Lean's standard axioms (Build run 1, below).
- Everything in "Measured", on the subtree, locally.
- `scripts/bump.py`'s logic without Lean (`tests/`), and its roots against the subtree's datasets: 287 roots for the
  forward step where evidence-core's `bridges.roots` gives 14 (a superset of them).

Not verified:
- A carry written from this repository's dataset into the site's store (none will be, until the site is ready).
- Anything on the whole library but the Build of this module and the dataset it publishes (run 2 below).
- `scripts/bump.py` as one run, and follow.yml: assembled from the steps run separately in the experiment.
- The module in `experiment/` with `import Mathlib`: it was compiled with the 838 Mathlib modules the subtree imports.

## Build

- [Run 1](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/48101196846) (2026-12-08, by hand, on
  84760d4): the pins resolved, Mathlib and the whole of Tau Ceti came from their caches (140,986 jobs, 7 minutes), the
  module built with `import Mathlib`, the tests of scripts/bump.py passed, and the 19 bridges rest on Lean's standard
  axioms. The extraction then stopped in its first part: `import Mathlib.NumberTheory.NumberField.Ostrowski failed,
  environment already contains 'IsNonarchimedean.apply_le_one_of_isIntegral' from
  TauCeti.Analysis.AbsoluteValue.Nonarchimedean`. Tau Ceti declares that name, Mathlib declares it too in a module Tau
  Ceti does not import, and `--restored` imports the bridges module, then all of Mathlib, in every part. Of Tau
  Ceti's 871,608 declarations it is the only one that shares a name with Mathlib. The module now imports only the 57
  modules that declare what it uses (scripts/Imports.lean, which scripts/bump.py now runs), which share no name with
  Tau Ceti.
  TauCetiProject/TauCeti#55880 (2026-12-09) renamed Tau Ceti's lemma. On 2026-12-11, none of Tau Ceti's 935,481
  declarations at 53445a2 (the site's dataset) shares a name with the 826,792 constants of Mathlib 9a422c5 and what
  it imports, so the module imports `Mathlib` again and the pin moved to 53445a2 (#2); `scripts/bump.py` narrows
  the imports only when asked (`--narrow-imports`).
- [Run 2](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/48111253374) (2026-12-08, by hand, on
  32c0e9d): **green**, 2 h 15 min. The module built with its 57 imports; the 19 bridges rest on Lean's standard
  axioms; the extraction of all of Tau Ceti and the bridges with `--restored` took 2 h 01 min in 8 parts (7,807
  modules each), with swap: 14.8 GB of memory and 13.8 GB of swap in use while the parts were merged, 1.1 GB of
  memory left. Since then the Build adds swap once per filesystem, up to 40 GB each (#1).
  It published [dataset-32c0e9dee1c6](https://github.com/TauCetiProject/TauCetiBridges/releases/tag/dataset-32c0e9dee1c6)
  (358 MB): 871,702 project nodes (Tau Ceti's 871,608 and the bridges' 94), hasher `ltb-meaning/2`, 21 goals of
  which 19 are proved (`List.utf8Encode` and `Nat.multichoose` open), and 410,414 declarations with a restored hash.
- That dataset is what the site's carries job reads (checked 2026-12-08, nothing written): it is TauCetiBridges' at
  its own commit, under the site's hash rule; the 12,244 declarations of the Coalgebra subtree have the same meaning
  and local hashes as in the site-style dataset of the same Tau Ceti commit; their 526 restored hashes and bridges are
  those of the local experiment; and `evidence-store carries` (0.11.0) reads it as a bridges dataset of the store and
  finds 0 carries for the store's records, as expected (the reviews made on Mathlib 048fffa are keyed by the old rule
  and rest on `Distrib`).

## Layout

```
lakefile.toml                      Tau Ceti at the site's pin; TrustAnnotations for its toolchain; the library TauCetiBridges
lake-manifest.json, lean-toolchain the pins (Tau Ceti's own Mathlib and toolchain)
TauCetiBridges.lean                imports the current module
TauCetiBridges/From<old7>.json     the cone: the old Mathlib's kernel terms, written by trust-extract bridge-export
TauCetiBridges/From<old7>.lean     bridge_import of the cone, and the bridges proved
scripts/bump.py                    bridge-gen's cone and ladder, with the changes Tau Ceti needs (its docstring)
tests/                             scripts/bump.py without Lean
experiment/                        the forward step's module, from the subtree
.github/workflows/build.yml        build, axioms, extract --restored, publish dataset-<commit12>   (pushes to main, pull requests, by hand)
.github/workflows/follow.yml       the pin follows the site's; at a Mathlib bump, scripts/bump.py  (every six hours, by hand)
.github/workflows/check.yml        a contribution only appends @[bridge] / @[bridge_refuted]         (pull requests)
.github/workflows/merge.yml        merges the bot's pull requests, and contributions that pass       (after Build, by hand; needs the bot)
```

## At each bump

1. Tau Ceti merges a Mathlib bump; the site pins a commit on it and publishes its dataset.
2. follow.yml sees the site's pin on a new Mathlib: it takes the site's datasets of the last commit pinned here and of
   the new pin, builds the old Mathlib from its cache in a workspace of its own, moves the pins, and runs
   scripts/bump.py: roots (upstream declarations whose meaning changed under declarations stale underneath), roots
   blocked by a rewritten structure or class, the cone of the others, goals that cannot be stated dropped, the proof
   ladder, mathlib-bridges' proofs for goals left open. It opens a pull request with the summary.
3. Build checks that the module builds and every bridge rests on `propext`, `Classical.choice` and `Quot.sound` only,
   extracts the dataset with `--restored`, and on main publishes it.
4. The site's carrier adds the carries that dataset justifies; the site's evidence check verifies each one against it.
5. Goals left open become issues `open bridge`. A pull request that only appends a `@[bridge]` theorem for one is
   merged once Check and Build pass, and the next dataset carries what it unblocks.
6. Between bumps the pin follows the site's, so that a review of a declaration changed since the bump can be carried
   too (a carry needs the declaration to have the same hash here as in the site's dataset).

## What it cannot do

- **A rewritten structure, class or inductive type** cannot be bridged: `bridge_import` rebuilds definitions and
  theorems only. Everything above it stays stale underneath. This is most of the volume (above).
- **Changed arguments**: the goal `∀ args, OLD.c args = c args` does not typecheck; it is dropped and reported.
- **A deleted declaration** has nothing to bridge to. A renamed one with the same meaning needs no bridge (names are
  not hashed); one renamed *and* rewritten is not carried.
- **Reviews older than the bump's old Mathlib**: a carry restores the old Mathlib's hashes only, so a review is
  carried bump by bump, from the version before each.

## Proposed upstream

`scripts/bump.py` works around three things in the LeanTrustBuilders tools, each proposed there (drafts, 2026-12-08):
- LeanTrustBuilders/bridge-gen#1: leave out after round 1 the roots that a changed structure blocks (the cone that did
  not settle in 12 rounds);
- LeanTrustBuilders/annotations#1: `bridge_import` leaves out, with a warning, a goal whose old and new versions have
  different types (the 19 goals that failed the module);
- LeanTrustBuilders/evidence-core#1: `bridges.roots(…, changed="meaning")` (14 roots against 287 on the forward step);
- and LeanTrustBuilders/bridge-gen#2 asks whether a bridge for a re-bundled class (`Distrib`) can be made sound.

Once they land, scripts/bump.py can call bridge-gen and evidence-core for those steps instead.

## Secrets and variables (none set yet: the owner's to create)

- `BRIDGES_APP_ID`, `BRIDGES_APP_KEY` (secrets), `BRIDGES_BOT` (variable, the App's bot login): a GitHub App installed
  here with Contents and Pull requests read and write, which opens Follow's pull requests and merges them and
  contributed bridges (merge.yml). Without it Follow lands its branch itself once its Build passes, and merge.yml
  does nothing.
- `SITE_DISPATCH_TOKEN` (secret): a token that may send a `repository_dispatch` to TauCetiProject/TauCetiReviewSite
  (Contents read and write on that repository alone), for the commented step at the end of build.yml. Without it
  the site still reads each new dataset at its next six-hourly carries run.

## Credits

Six bridges in `TauCetiBridges/From048fffa.lean` (`WellFounded.fixF`, `WellFounded.fix`, `Nat.instInfSet`,
`Nat.instSupSet`, `Nat.instConditionallyCompleteLinearOrderBot`, `instCompleteLinearOrderENat`) are the proofs of
[LeanTrustBuilders/mathlib-bridges](https://github.com/LeanTrustBuilders/mathlib-bridges) (#14) for the same goals from
Mathlib fc4f59e, with the namespace renamed; that repository has no licence file. The cone files are generated from
Mathlib (Apache-2.0). This repository: Apache-2.0 (LICENSE).
