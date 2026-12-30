import Teorema1377EjemploMod9

namespace Teorema1377EjemploMod9Verificado

open MILO.SC10Mod9

/-- Teorema #1377 (`MILO.SC10Mod9.ejemplo`). -/
theorem teorema_1377_ejemplo :
    (70 ^ 2 : ℕ) % 181 = 13 ∧ (13 : R) = 4 ∧ (17 : R) = -1 ∧ (181 : R) = 1 :=
  MILO.SC10Mod9.ejemplo

/-- Motor 1: división euclidiana exacta `70 ^ 2 = 27 * 181 + 13` y primalidad de `13, 17, 181` (todos `≡ 1 mod 4`). -/
theorem motor1_division_euclidiana_y_clases_mod4 :
    70 ^ 2 = 4900 ∧ 4900 = 27 * 181 + 13 ∧ 13 % 4 = 1 ∧ 17 % 4 = 1 ∧ 181 % 4 = 1 := by
  decide

/-- Motor 2: verificación completa de las tres leyes mod `9` sobre `(13, 17, 181)`:
    `(17 : R)^2 = 1`, `(181 : R)^2 = 1` y `(13 : R)^3 = 1`. -/
theorem motor2_leyes_mod9_sobre_testigo :
    (17 : R) ^ 2 = 1 ∧ (181 : R) ^ 2 = 1 ∧ (13 : R) ^ 3 = 1 ∧
    (13 : R) ^ 1 ≠ 1 ∧ (13 : R) ^ 2 ≠ 1 := by
  decide

/-- Motor 3: filtro completo `3 ∣ h` instanciado directamente sobre la terna testigo `(p=13, q=17, r=181)`. -/
theorem motor3_filtro_instanciado_13_17_181 (x : ℤ) (h b c : ℕ)
    (eqn : x ^ 2 + (181 : ℤ) ^ (4 * c) = (13 : ℤ) ^ h * (17 : ℤ) ^ (2 * b)) : 3 ∣ h := by
  have he := congrArg (Int.castRingHom R) eqn
  simp only [map_add, map_mul, map_pow, Int.coe_castRingHom] at he
  have h13 : ((13 : ℤ) : R) = 4 := by decide
  have h17 : ((17 : ℤ) : R) ^ 2 = 1 := by decide
  have h181 : ((181 : ℤ) : R) ^ 2 = 1 := by decide
  have h13_3 : ((13 : ℤ) : R) ^ 3 = 1 := by decide
  have hc : 4 * c = 2 * (2 * c) := by omega
  rw [hc, pow_mul, h181, one_pow, pow_mul, h17, one_pow, mul_one] at he
  have hd : h = 3 * (h / 3) + h % 3 := by omega
  have ph : ((13 : ℤ) : R) ^ h = ((13 : ℤ) : R) ^ (h % 3) := by
    conv_lhs => rw [hd]
    rw [pow_add, pow_mul, h13_3, one_pow, one_mul]
  rw [ph, h13] at he
  have hres : ∀ (u : R) (j : Fin 3), u ^ 2 + 1 = (4 : R) ^ j.val → j.val = 0 := by decide
  have hz := hres (x : R) ⟨h % 3, by omega⟩ he
  change h % 3 = 0 at hz
  omega

/-- Motor 4: paridad impar `h = k + 2e` combinada con `3 ∣ h` fuerza `h % 6 = 3`. -/
theorem motor4_clase_mod6_impar (k e : ℕ) (hk : k % 2 = 1) (hd : 3 ∣ k + 2 * e) :
    (k + 2 * e) % 6 = 3 := by
  omega

/-- Teorema Maestro #1377. -/
theorem teorema_maestro_1377 :
    ((70 ^ 2 : ℕ) % 181 = 13 ∧ (13 : R) = 4 ∧ (17 : R) = -1 ∧ (181 : R) = 1) ∧
    (70 ^ 2 = 27 * 181 + 13) ∧
    (∀ (x : ℤ) (h b c : ℕ), x ^ 2 + (181 : ℤ) ^ (4 * c) = (13 : ℤ) ^ h * (17 : ℤ) ^ (2 * b) → 3 ∣ h) :=
  ⟨teorema_1377_ejemplo, by decide, motor3_filtro_instanciado_13_17_181⟩

#print axioms teorema_1377_ejemplo
#print axioms motor1_division_euclidiana_y_clases_mod4
#print axioms motor2_leyes_mod9_sobre_testigo
#print axioms motor3_filtro_instanciado_13_17_181
#print axioms motor4_clase_mod6_impar
#print axioms teorema_maestro_1377

end Teorema1377EjemploMod9Verificado
