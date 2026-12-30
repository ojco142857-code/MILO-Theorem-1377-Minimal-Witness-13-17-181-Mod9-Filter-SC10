import Mathlib.Data.ZMod.Basic

/-!
# Teorema #1377 de MILO (`MILO.SC10Mod9.ejemplo`)
Extracto puro de `FORMAL_N3/SC10Mod9_8_104.lean` (línea 34).
-/

namespace MILO.SC10Mod9

abbrev R := ZMod 9

/-- Teorema #1377 de MILO (`ejemplo`). -/
theorem ejemplo : (70 ^ 2 : ℕ) % 181 = 13 ∧ (13 : R) = 4 ∧ (17 : R) = -1 ∧ (181 : R) = 1 := by
  decide

end MILO.SC10Mod9
