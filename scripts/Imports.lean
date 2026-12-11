import Lean

/-!
# The imports a bridges module needs

A bridges module written with `import Mathlib` cannot be imported next to the whole of Tau Ceti when Tau Ceti declares
a name that Mathlib also declares in a module Tau Ceti does not import, and `trust-extract --restored` imports the
bridges module in every part of the extraction. On 2026-12-08 there was one such name,
`IsNonarchimedean.apply_le_one_of_isIntegral` (also in `Mathlib.NumberTheory.NumberField.Ostrowski`);
TauCetiProject/TauCeti#55880 renamed it, and the modules import `Mathlib` again. Should a name clash again,
`scripts/bump.py --narrow-imports` narrows a module's imports with this script to the modules that declare the
constants its own declarations use: the old copies' types and values, the goals, and the bridges' proofs. For
`TauCetiBridges.From048fffa` that is 57 modules.

  lake env lean --run scripts/Imports.lean <Module> <out.json>

writes the modules, sorted, as a JSON list (the module itself and Lean's `Init` left out).
-/

open Lean

def main (args : List String) : IO UInt32 := do
  let [modS, outS] := args | IO.eprintln "usage: lean --run scripts/Imports.lean <Module> <out.json>"; return 2
  initSearchPath (← findSysroot)
  let mod := modS.toName
  let env ← importModules #[{ module := mod }] {}
  let some idx := env.getModuleIdx? mod | IO.eprintln s!"{mod} is not imported"; return 1
  let names := env.header.moduleNames
  let mut mods : NameSet := {}
  for c in env.header.moduleData[idx.toNat]!.constants do
    let used : Array Name := c.type.getUsedConstants ++
      (match c.value? (allowOpaque := true) with | some v => Expr.getUsedConstants v | none => #[])
    for u in used do
      if let some j := env.getModuleIdxFor? u then
        let m := names[j.toNat]!
        unless j == idx || (`Init).isPrefixOf m do mods := mods.insert m
  let out := mods.toList.map toString |>.toArray.qsort (· < ·)
  IO.FS.writeFile outS (toJson out).compress
  IO.println s!"{mod}: {out.size} modules declare what it uses"
  return 0
