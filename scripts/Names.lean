import Lean

/-!
# The names a module brings

`trust-extract --restored` imports the bridges module next to the whole of Tau Ceti in every part of the extraction,
and Lean refuses two declarations of one name: when Tau Ceti declares a name that a Mathlib module it does not
import declares too, and the bridges module imports that module, every part fails (`environment already contains`).
It happened on 2026-12-08 (`IsNonarchimedean.apply_le_one_of_isIntegral`) and at the first bump, on 2026-12-13
(`HasDerivWithinAt.mem_posTangentConeAt`, in `Mathlib.Analysis.Calculus.TangentCone.Deriv`, which Mathlib added
after Tau Ceti had it). `scripts/bump.py` compares what this script writes with the names Tau Ceti declares (the
site's dataset), before the module is committed.

  lake env lean --run scripts/Names.lean <Module> <out.txt>

writes, one a line, `<name>\t<module>` for every constant of the environment that importing `<Module>` gives,
except those `<Module>` declares itself.
-/

open Lean

def main (args : List String) : IO UInt32 := do
  let [modS, outS] := args | IO.eprintln "usage: lean --run scripts/Names.lean <Module> <out.txt>"; return 2
  initSearchPath (← findSysroot)
  let mod := modS.toName
  let env ← importModules #[{ module := mod }] {}
  let names := env.header.moduleNames
  let h ← IO.FS.Handle.mk outS .write
  let mut k := 0
  for i in [0:names.size] do
    if names[i]! == mod then continue
    for c in env.header.moduleData[i]!.constNames do
      h.putStrLn s!"{c}\t{names[i]!}"
      k := k + 1
  IO.println s!"{mod}: {k} constants in the {names.size - 1} modules it imports"
  return 0
