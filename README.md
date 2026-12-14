# Tau Ceti bridges

Bridges between the old and the new versions of the Mathlib definitions that Tau Ceti's Mathlib bumps rewrite, and
the dataset by which the [Tau Ceti review site](https://github.com/TauCetiProject/TauCetiReviewSite) is to carry
reviews across a bump.

**Status (2026-12-14): live, and carrying.** The review site takes carries (TauCetiReviewSite#1289): its carries
workflow reads the latest dataset published here every six hours and after each of its own datasets, and writes as
the GitHub App `tauceti-carrier`. Here, Follow runs every six hours, Build runs on every push to main and publishes,
and Merge runs after each Build. Two things are not set up, and are the owner's to create (Secrets and variables,
below): the token that lets Build tell the site at once, and the bridges bot. Without the bot, the Build of Follow's
branch lands it, and people merge contributed bridges. The module is `From9a422c5`, the bridges of Tau Ceti's Mathlib
bump of 2026-12-12 (9a422c5 → a7bad5a): 1,084 bridges, by which the site's carrier carried 1,772 records on
2026-12-14 ("The first bump", below).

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

The module in `TauCetiBridges/` until the first bump (2026-12-14), `From048fffa`, was that backward step's: bridges
from Mathlib 048fffa into 9a422c5, for the subtree's roots. It carried nothing (the reviews it would serve are keyed
by the old hash rule, and rest on `Distrib`); it was there so that Build ran end to end at the pin. Its cone had 118 constants; of 41 goals,
19 could not be stated and were dropped, 13 were proved by the ladder, 6 by proofs taken from mathlib-bridges (below),
and 3 were open (`List.utf8Encode`, `Nat.multichoose`, `Nat.multichoose._unary`). The forward step's module, computed
on the subtree, is in `experiment/`. The first module for the whole library is `From9a422c5` ("The first bump").

## Verified and not

Verified:
- A move of the pin without a bump, landed by the Build of Follow's branch (2026-12-14):
  [Follow](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49211382719) took five minutes, and
  [its branch's Build](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49212023906) moved main to
  8122fed and published `dataset-8122feda8c02` (Tau Ceti 5979d7e). Under scripts/guard.sh the largest part took
  42 minutes (38 without) with 7 GB of the runner's memory free at its peak, and the merge 15 minutes with 3 GB free
  (1 GB without).
- At the first bump, on GitHub (2026-12-13 and 14, "The first bump"): scripts/bump.py as one run in Follow's first
  job; the Build in parts of the module it made, on the whole library; the dataset, as the site's carrier read it;
  1,772 carries written to the site's store by the carrier App and passed by the site's Evidence check.
- `TauCetiBridges.From048fffa` builds at Mathlib 9a422c5 (Lean 4.37.0-rc1), with `import Mathlib` and with the 57
  modules that declare what it uses (below), locally on 2026-12-08; on GitHub it built with `import Mathlib`, and
  `bridge-gen axioms` found all 19 of its bridges on Lean's standard axioms (Build run 1, below).
- Everything in "Measured", on the subtree, locally.
- `scripts/bump.py`'s logic without Lean (`tests/`), and its roots against the subtree's datasets: 287 roots for the
  forward step where evidence-core's `bridges.roots` gives 14 (a superset of them).

Not verified:
- scripts/guard.sh's limit on a run that would otherwise lose its runner (it cannot be made to happen), and
  retry.yml (it runs from main only, after a Build that failed).
- The module in `experiment/` with `import Mathlib`: it was compiled with the 838 Mathlib modules the subtree imports.

## The first bump (2026-12-12, Mathlib 9a422c5 → a7bad5a, Lean 4.37.0-rc1 → -rc2)

Tau Ceti bumped at 07:13 UTC (TauCetiProject/TauCeti#56588). Nothing was carried for a day and a half, for four
reasons, each mended on 2026-12-13:

1. **Build on main lost its runner** ([run](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/48857089781),
   2026-12-11): `The hosted runner lost communication with the server`, 67 minutes into the extraction; the step's
   log did not survive. One part of the extraction alone has 12.8 GB resident on a runner of 15 GB, and the one
   process kept every part's result until the end. The extraction now runs each part on a runner of its own
   (`trust-extract --only-part`) and merges them on one more (`--merge-parts`): the same dataset, in about an hour
   instead of two to two and a half. That alone did not end it: on 2026-12-14 the largest part lost its runner
   again, on a runner of its own ([run](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49199360432),
   the Build of #5; the same part passed in four other Builds). Each part and the merge now run under
   scripts/guard.sh, in a cgroup whose `memory.high` is 4 GB below the runner's memory, so that it is the
   extraction that is slowed and swapped, not the runner's agent; and retry.yml runs the jobs that lost their
   runner again, twice at most. The largest part's memory peaks while it computes `bridge.restored`: 8.5 GB in
   use and 6 GB in swap.
6. **Tau Ceti's cache behind Cloudflare** (2026-12-14, the Build that landed the next pin): the cache answered one
   runner with Cloudflare's "Just a moment..." page, `lake cache get` failed, and the job went on, as written, to
   build Tau Ceti from source: 64 minutes of it before it was stopped by hand and run again. The job now tries the
   cache five times and then fails, and retry.yml runs it again.
2. **Follow took the site's pin before its dataset existed**
   ([run](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/48989382265), 2026-12-12 15:06):
   `release not found` for `dataset-c7c4564a2d2b`, which the site published at 19:44. The site moves its pin, then
   extracts for two hours and more. Follow now pins the commit the site is *built from* (scripts/pins.py: the pin
   once its dataset is published, the newest published dataset until then), and takes as the old side the newest
   site dataset on the old Mathlib rather than the commit pinned here.
3. **scripts/bump.py did not end** ([run](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49083500699),
   2026-12-13 07:45, cancelled by its own 340-minute limit at 13:26 with nothing printed). Measured since, on the
   same two datasets (e0c9948 and b8a530d): 5,615 roots, 4,438 of them blocked in round 1, a cone of 4,569
   constants (3,058 theorems with their proofs), 1,259 goals. Three steps do not scale to that:
   - *the goals that cannot be stated*: one Lean module per goal, each importing Mathlib and rebuilding the whole
     cone (40 s each, four at a time: three and a half hours on a fast machine). Now one run of Lean for all of
     them (scripts/Goals.lean.in): 38 s, 32 of the 1,259 cannot be stated.
   - *the cone file*: `trust-extract bridge-export` (0.18.3) takes time quadratic in the number of expression
     nodes (it copies its array of nodes at each one it adds); the cone has 1,067,204. More than 40 minutes in one
     run, 80 s in runs of 150 constants merged (`export_cone`, `merge_cones`): the same file, 27 MB.
   - *the cone*: a theorem's proof can reach a rewritten class too, and bridge-gen follows the proofs of roots that
     are blocked anyway; its closure was still growing after 16 rounds. `settle` leaves out after every round the
     roots found blocked: 13 rounds, 192 more roots blocked through proofs, 985 kept.
   It also printed nothing until its end, and Follow waited for the two-and-a-half-hour Build inside the same
   340-minute job. bump.py now says where it is; the ladder (scripts/Ladder.lean.in, bridge-gen's with a time
   limit, results written as they come, and a restart after the goal Lean dies on) is bounded; Follow is two jobs.
4. **A name of Tau Ceti's that the new Mathlib declares too**
   ([run](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49173287842), the first Build of the new
   module): `import Mathlib.Analysis.Calculus.TangentCone.Deriv failed, environment already contains
   'HasDerivWithinAt.mem_posTangentConeAt' from TauCeti.Analysis.Calculus.TangentCone.Basic`, in all 8 parts. It is
   the only one of Tau Ceti's 958,567 names (at 51781f9) among the 832,535 constants of Mathlib a7bad5a and what it
   imports, and the same thing as on 2026-12-08 (Build, run 1). bump.py now compares the names the module's imports
   bring (scripts/Names.lean) with Tau Ceti's, and on a clash narrows the imports to the modules that declare what
   the module uses (1,142, which bring 641,455 constants and not that one). Tau Ceti's lemma should go (Mathlib has
   it now).
5. Follow would then have built everything twice (its branch, then main again to publish), waiting for the first
   Build inside a job of six hours while the organisation's runners were busy (767 runs queued on 2026-12-13; a
   Build of ten jobs took 1 h 54 min instead of one hour). The Build of Follow's branch now lands the branch
   itself and publishes the dataset it extracted, since main becomes that very commit, and Follow does not wait.

### What it gave

- **The module** ([Follow, run 49177554734](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49177554734),
  its `bridges` job, 33 minutes, bump.py 27 of them): 5,615 roots; **4,630 blocked** by a rewritten structure, class
  or inductive type (`ConditionallyCompleteLattice` 4,017, `ConditionallyCompleteLinearOrder` 1,694,
  `ConditionallyCompleteLinearOrderBot` 1,567, `ContinuousAdd` 1,557, `IsTopologicalAddGroup` 1,229,
  `IsUniformAddGroup` 819, `MeasureTheory.OuterMeasure` 586, `MeasureTheory.Measure` 584, …; a root can be under
  several); 985 kept. Their cone: 4,569 constants in 13 rounds, 1,259 goals: 32 cannot be stated, 5 are not in the
  new version, **1,222 stated, 1,084 proved** (1,080 by `rfl`, 2 by `rfl` at reducible and instances transparency,
  1 by rewriting with lower bridges, 1 by splitting the structure), **138 open** (`Real.sqrt`, `Circle` and what is
  built on them, among others). Imports narrowed to 1,142 modules.
- **The dataset** ([Build, run 49183091932](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49183091932),
  of Follow's branch, 1 h 54 min with its jobs waiting for runners; parts 15 to 38 minutes with 13.2 GB resident at
  most, the merge 18 minutes with 14.2 GB resident and 11.8 GB of swap):
  [dataset-fdda72b2c6bb](https://github.com/TauCetiProject/TauCetiBridges/releases/tag/dataset-fdda72b2c6bb), 962,804
  project nodes at Tau Ceti 51781f9, 1,084 bridges on Lean's standard axioms, 454,592 rows of `bridge.restored`.
  **97,529 declarations get back the hash they had on the old Mathlib** (92,360 through definitional bridges, 5,169
  through proved equalities), of the 600,000 or so that went stale underneath; for 347,574 the restored hash is neither the
  old nor the new one (something unbridged changed beneath them too).
- **The carries** ([the site's run 49197091790](https://github.com/TauCetiProject/TauCetiReviewSite/actions/runs/49197091790),
  2026-12-14 02:15, by hand; the first push by `tauceti-carrier[bot]`, TauCetiReviewSite 1a2aeec, which the site's
  Evidence check passed): **1,772 carries on 1,198 declarations**: 1,287 AI approvals and 1 problem report (1,225
  definitional, 63 by equality), 420 tests, 64 namings. Of the 8,071 AI reviews that went stale at the bump, 1,288
  (16%) are current again. Of the other 6,783, 6,614 rest on `ConditionallyCompleteLattice` (674 on nothing else
  rewritten), which Mathlib re-bundled: no bridge can state a class equal to its old version.
- Landing was by hand this once: Follow ran from the pull request's branch (#4) with `land` off, and when that
  branch's Build and the pull request's had passed, main was moved to Follow's commit and the dataset of that Build
  published, as the workflow does.

## Structure bridges (2026-12-14, the bump of 2026-12-12 again)

LeanTrustBuilders released structure bridges on 2026-12-14 (LeanTrustBuilders/bridge-gen#2). A rewritten structure that
is a root and has the same data fields in both versions is rebuilt as an inductive type `OLD.S`. Its goal is that the
two versions have the same data and equivalent `Prop` fields, and `bridge_structure` (TrustAnnotations main) proves
it. What rests on it gets its old hash back with the relation `up-to` (trust-extract 0.20's `bridge.restored/2`), which
evidence-core 0.22 carries. The tools here moved to bridge-gen 0.5.0, TrustAnnotations 7f074e7 and trust-extract 0.20.1
("Upstream", below). Follow computed the bridges of the bump of 2026-12-12 again with them, by hand, with the input
`bump_from`: [run 49342474944](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49342474944), from the
site's datasets e0c9948 (Mathlib 9a422c5) and 5979d7e (a7bad5a), as at the first bump.

- **Roots:** 5,615, as before. Blocked: **4,595** (4,630 at the first bump). 35 rewritten structures that are roots
  themselves are no longer blocked.
- **The 35 structure roots:**
  - 5 have no goal: the two versions do not have the same data. They are `ConditionallyCompleteLattice` and the four
    C⋆-algebra classes `CStarAlgebra`, `CommCStarAlgebra`, `NonUnitalCStarAlgebra`, `NonUnitalCommCStarAlgebra`.
  - 30 have a goal. `bridge_structure` proved 27; `grind` proved none of the other 3 (`CStarModule`,
    `NumberField.IsTotallyReal`, `NumberField.IsTotallyComplex`).
  - **20 structure bridges are in the module.** The other 7 proved ones do not build with the narrowed imports below,
    and were dropped: `Algebra.IsGeometricallyReduced`, `AlgebraicGeometry.LocallyRingedSpace`,
    `ContinuousLinearMap.IsFredholm`, `HenselianRing`, `ProjectiveSpectrum`, `Submodule.IsCoideal`,
    `TopCat.Presheaf.EtaleSpace`.
  - The 20 are `AddSubgroup.FiniteIndex`, `Subgroup.FiniteIndex`, the two `IsFiniteRelIndex`, `AffineBasis`,
    `Algebra.FinitePresentation`, `Algebra.Presentation`, `Algebra.QuasiFinite`,
    `AlgebraicGeometry.PresheafedSpace.Hom`, `CoxeterSystem`, `DiscreteTiling.PlacedTile`,
    `DividedPowers.IsDPMorphism`, `HeytingHomClass`, `Ideal.LiesOver`, `IsAdjoinRoot`, `IsAzumaya`, `IsPRadical`,
    `Module.Relations.Solution.IsPresentation`, `Ring.HasFiniteQuotients` and `SheafOfModules.GeneratingSections`.
- **Goals in all:** 1,252 stated, **1,104 proved** (1,080 by `rfl`, 20 by `bridge_structure`, 4 otherwise), 148 open,
  32 not stated (arguments changed), 42 not in the new version. The cone has 4,639 constants. The imports are narrowed
  to 1,158 modules because of the clash with `HasDerivWithinAt.mem_posTangentConeAt`. bump.py took 26 minutes.
- **What still blocks:** `ConditionallyCompleteLattice` blocks 4,020 roots, and with it its linear orders. It also
  blocks, through them, `ContinuousAdd`, `IsTopologicalAddGroup`, `IsUniformAddGroup`, `T2Space` and the measure
  classes. Those are blocked *by* `ConditionallyCompleteLattice`, not rewritten themselves. mathlib4#35674 gave the
  class `OrderSupSet`, and its two versions do not have the same data in the sense of the structure goal: the same
  fields, in the same positions, of the same types. LeanTrustBuilders found that its axioms differ too (`sSup ∅ = ⊥`
  where there is a bottom). No bridge carries what rests on it, by design.
- **What it can carry** (the site's store against the site's dataset of 5979d7e, each stale review's roots read in the
  old dataset's meaning closure):
  - 6,880 AI reviews are stale underneath. 6,618 of them (96%) rest on `ConditionallyComplete*`.
  - 124 rest on another rewritten structure or inductive type that no bridge serves; 57 on an open goal; 46 have no
    root found.
  - **7** rest only on bridged roots and proved structures, so `up-to` carries could recover them. 28 rest only on
    bridged roots, as at the first bump.
  - The exact numbers are the dataset's (the Build below).

Three things the run had to work around, each in scripts/bump.py, none upstream yet:
1. `bridge_import` (TrustAnnotations 7f074e7) orders an old copy by what its type and value mention, and adds a
   structure together with its constructor.
   - A constructor that mentions a cone constant the type does not could therefore come first. `AddSubgroup.FiniteIndex`,
     whose field is about `AddSubgroup.index`, is one; 33 structures were like it.
   - The kernel then refused the module: `unknown constant ….OLD.AddSubgroup.index`
     ([run 49316800926](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49316800926)).
   - bump.py now gives such a structure its constructor's type as its `value` in the cone file. `bridge_import` orders
     by the value and does not read it when it rebuilds an inductive type.
2. With narrowed imports, a bridge proved with all of Mathlib imported can fail: its proof needs more than its term
   mentions. 7 structure bridges did ([run 49331864029](https://github.com/TauCetiProject/TauCetiBridges/actions/runs/49331864029)).
   bump.py drops the bridges at whose lines the narrowed build reports errors. Renaming Tau Ceti's
   `HasDerivWithinAt.mem_posTangentConeAt`, which Mathlib now has, would let the module import all of Mathlib and keep them.
3. The ladder's results now say which goals are structures (`kind`), and its rungs for them are bridge-gen 0.5.0's.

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
scripts/Ladder.lean.in             bridge-gen's proof ladder, bounded in time and restartable (bump.py fills it in)
scripts/Imports.lean, Names.lean    the modules a bridges module uses; the names its imports bring (a clash with Tau Ceti's)
scripts/pins.py                    the commit Follow pins, and the two site datasets of a bump
scripts/summary.py                 bump.py's summary in a few lines (the pull request, the commit, the run's page)
scripts/extractor.sh, swap.sh      the site's trust-extract for a toolchain; swap on the runner's disks
scripts/guard.sh                   a command with its memory kept below the runner's (the extraction)
tests/                             the scripts without Lean or GitHub
.github/actions/workspace          the built workspace (Lean, Mathlib and Tau Ceti from their caches, lake build)
experiment/                        the forward step's module, from the subtree
.github/workflows/build.yml        build, axioms; extract --restored in 8 parts, a runner each; merge; publish dataset-<commit12>; land Follow's branch   (pushes to main, pull requests, by hand)
.github/workflows/follow.yml       the pin follows the site's; at a Mathlib bump, scripts/bump.py; the branch and its Build  (every six hours, by hand)
.github/workflows/retry.yml        runs again the jobs of a Build that lost their runner                (after a failed Build)
.github/workflows/check.yml        a contribution only appends @[bridge] / @[bridge_refuted]         (pull requests)
.github/workflows/merge.yml        merges the bot's pull requests, and contributions that pass       (after Build, by hand; needs the bot)
```

## At each bump

1. Tau Ceti merges a Mathlib bump; the site pins a commit on it and publishes its dataset.
2. follow.yml sees the commit the site is built from on a new Mathlib: its first job takes the site's datasets of
   the last commit on the old Mathlib and of that commit, builds the old Mathlib from its cache in a workspace of
   its own, moves the pins, and runs scripts/bump.py: roots (upstream declarations whose meaning changed under
   declarations stale underneath), roots blocked by a rewritten structure or class (round by round), the cone of
   the others, goals that cannot be stated dropped, the proof ladder, mathlib-bridges' proofs for goals left open.
   Its second job commits that to the branch follow-<pin12> with the summary and starts the branch's Build.
3. Build checks that the module builds and every bridge rests on `propext`, `Classical.choice` and `Quot.sound` only,
   extracts the dataset with `--restored`, and on main publishes it. The Build of Follow's branch then lands the
   branch (main moves to its commit) and publishes that dataset, which is main's.
4. The site's carrier adds the carries that dataset justifies; the site's evidence check verifies each one against it.
5. Goals left open become issues `open bridge`. A pull request that only appends a `@[bridge]` theorem for one is
   merged once Check and Build pass, and the next dataset carries what it unblocks.
6. Between bumps the pin follows the site's, so that a review of a declaration changed since the bump can be carried
   too (a carry needs the declaration to have the same hash here as in the site's dataset).

## What it cannot do

- **A rewritten structure or class whose data or axioms changed**, or an inductive type: a structure that is a root
  and has the same data fields in both versions gets a structure goal (same data, equivalent `Prop` fields; carries
  `up-to`, "Structure bridges" below), but one whose data changed gets no goal, and one whose axioms changed an
  unprovable one (`ConditionallyCompleteLattice` at the bump of 2026-12-12: mathlib4#35674 gave it `sSup ∅ = ⊥`
  where there is a bottom). Everything above it stays stale underneath. So does a declaration that pattern-matches
  on a re-bundled structure (its matcher's type holds the `Prop` field's type), and a definition that was rewritten
  itself and rests on a re-bundled structure (it cannot be rebuilt through it).
- **Changed arguments**: the goal `∀ args, OLD.c args = c args` does not typecheck; it is dropped and reported.
- **A deleted declaration** has nothing to bridge to. A renamed one with the same meaning needs no bridge (names are
  not hashed); one renamed *and* rewritten is not carried.
- **Reviews older than the bump's old Mathlib**: a carry restores the old Mathlib's hashes only, so a review is
  carried bump by bump, from the version before each.

## Upstream

What `scripts/bump.py` worked around in the LeanTrustBuilders tools was merged on 2026-12-14, and is called there now:
- bridge-gen#1 and #3 (blocked roots left out after every round): **bridge-gen 0.5.0** (`cone.compute`; #1 alone is
  in 0.3.0). bridge-gen#4 (a ladder with time limits that keeps what it proved) is in 0.5.0 too, but
  scripts/Ladder.lean.in stays: it also restarts after a goal Lean dies on, and rewrites a goal only with the bridges
  its declaration mentions (with a thousand goals, `try rw` with every bridge proved so far is a thousand a rung).
- annotations#1 (`bridge_import` leaves out a goal that cannot be stated, with a warning): **TrustAnnotations main**
  (7f074e7, Lean 4.37.0-rc2; for 4.37.0-rc1 the branch lean-v4.37.0-rc1, 6173c94). No tag holds it: the
  annotations' tags are one per toolchain, and `v4.37.0-rc2` is a43659d (2026-12-03). scripts/Goals.lean.in went.
- extractor#5 (`bridge-export` in linear time): **trust-extract 0.20.1** (both toolchains). The chunked export went;
  its merge did not know the constructors 0.20 exports for structures.
- evidence-core#1 (`roots(changed="meaning")`) was closed for evidence-core 0.21.0's upstream closure, which needs
  both datasets extracted with `--upstream-closure meaning` (or `term`); the site's are not, so bump.py keeps its
  own `roots`.
- bridge-gen#2 (a bridge for a re-bundled class) became **structure bridges** (bridge-gen 0.4.0, TrustAnnotations
  main, trust-extract 0.20.0, evidence-core 0.22.0): below.

## Secrets and variables (none set yet: the owner's to create)

- `BRIDGES_APP_ID`, `BRIDGES_APP_KEY` (secrets), `BRIDGES_BOT` (variable, the App's bot login): a GitHub App installed
  here with Contents and Pull requests read and write, which opens Follow's pull requests and merges them and
  contributed bridges (merge.yml). Without it Follow lands its branch itself once its Build passes, and merge.yml
  does nothing.
- `SITE_DISPATCH_TOKEN` (secret): a token that may send a `repository_dispatch` to TauCetiProject/TauCetiReviewSite
  (Contents read and write on that repository alone), for the commented step at the end of build.yml. Without it
  the site still reads each new dataset at its next six-hourly carries run.

## Credits

Six bridges in the first module, `TauCetiBridges/From048fffa.lean` (in this repository's history; `WellFounded.fixF`, `WellFounded.fix`, `Nat.instInfSet`,
`Nat.instSupSet`, `Nat.instConditionallyCompleteLinearOrderBot`, `instCompleteLinearOrderENat`) are the proofs of
[LeanTrustBuilders/mathlib-bridges](https://github.com/LeanTrustBuilders/mathlib-bridges) (#14) for the same goals from
Mathlib fc4f59e, with the namespace renamed; that repository has no licence file. The cone files are generated from
Mathlib (Apache-2.0). This repository: Apache-2.0 (LICENSE).
