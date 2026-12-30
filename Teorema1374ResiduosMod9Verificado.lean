import Mathlib.Data.ZMod.Basic
import Teorema1374ResiduosMod9

namespace Teorema1374ResiduosMod9Verificado

open Teorema1374ResiduosMod9

/-- Teorema #1374 (`MILO.SC10Mod9.residuos`). -/
theorem teorema_1374_residuos : ∀ (x p : R) (j : Fin 3),
    (p = 4 ∨ p = 7) → x ^ 2 + 1 = p ^ j.val → j.val = 0 :=
  Teorema1374ResiduosMod9.teorema_1374_residuos

/-- Motor 1: caracterización exacta de la imagen de `x ↦ x^2 + 1` en `ZMod 9` (`{1, 2, 5, 8}`). -/
theorem motor1_imagen_cuadrados_mas_uno_mod9 :
    ∀ x : R, x ^ 2 + 1 = 1 ∨ x ^ 2 + 1 = 2 ∨ x ^ 2 + 1 = 5 ∨ x ^ 2 + 1 = 8 := by
  decide

/-- Motor 2: consecuencia adicional `3 ∣ x` (i.e. `x ∈ {0, 3, 6}`) en el único resto admisible `j = 0`. -/
theorem motor2_fuerza_tres_dvd_x :
    ∀ (x p : R) (j : Fin 3),
      (p = 4 ∨ p = 7) → x ^ 2 + 1 = p ^ j.val → j.val = 0 ∧ (x = 0 ∨ x = 3 ∨ x = 6) := by
  decide

/-- Motor 3: puente completo al filtro `3 ∣ h` para la ecuación `x^2 + r^(4c) = p^h * q^(2b)` en `ZMod 9`. -/
theorem motor3_filtro_completo_sc10 (p q r x : ℤ) (h b c : ℕ)
    (hp : (p : R) = 4 ∨ (p : R) = 7)
    (hq : (q : R) = 1 ∨ (q : R) = -1)
    (hr : (r : R) = 1 ∨ (r : R) = -1)
    (eqn : x ^ 2 + r ^ (4 * c) = p ^ h * q ^ (2 * b)) : 3 ∣ h := by
  have hsq : ∀ y : R, y = 1 ∨ y = -1 → y ^ 2 = 1 := by decide
  have hcub : ∀ y : R, y = 4 ∨ y = 7 → y ^ 3 = 1 := by decide
  have he := congrArg (Int.castRingHom R) eqn
  simp only [map_add, map_mul, map_pow, Int.coe_castRingHom] at he
  have hc : 4 * c = 2 * (2 * c) := by omega
  rw [hc, pow_mul, hsq _ hr, one_pow, pow_mul, hsq _ hq, one_pow, mul_one] at he
  have hd : h = 3 * (h / 3) + h % 3 := by omega
  have ph : (p : R) ^ h = (p : R) ^ (h % 3) := by
    calc (p : R) ^ h = (p : R) ^ (3 * (h / 3) + h % 3) := congrArg (fun n : ℕ => (p : R) ^ n) hd
      _ = (p : R) ^ (h % 3) := by rw [pow_add, pow_mul, hcub _ hp, one_pow, one_mul]
  rw [ph] at he
  have hz := teorema_1374_residuos (x : R) (p : R) ⟨h % 3, by omega⟩ hp he
  change h % 3 = 0 at hz
  omega

/-- Motor 4: maximalidad de `{4, 7}` mediante testigos explícitos con `j = 1` para toda unidad `p ∈ {1, 2, 5, 8}`. -/
theorem motor4_maximalidad_y_contraejemplos :
    ((0 : R) ^ 2 + 1 = (1 : R) ^ 1) ∧
    ((1 : R) ^ 2 + 1 = (2 : R) ^ 1) ∧
    ((2 : R) ^ 2 + 1 = (5 : R) ^ 1) ∧
    ((4 : R) ^ 2 + 1 = (8 : R) ^ 1) := by
  decide

/-- Teorema Maestro #1374. -/
theorem teorema_maestro_1374 :
    (∀ (x p : R) (j : Fin 3), (p = 4 ∨ p = 7) → x ^ 2 + 1 = p ^ j.val → j.val = 0) ∧
    (∀ x : R, x ^ 2 + 1 = 1 ∨ x ^ 2 + 1 = 2 ∨ x ^ 2 + 1 = 5 ∨ x ^ 2 + 1 = 8) ∧
    (∀ (x p : R) (j : Fin 3), (p = 4 ∨ p = 7) → x ^ 2 + 1 = p ^ j.val → j.val = 0 ∧ (x = 0 ∨ x = 3 ∨ x = 6)) ∧
    (((0 : R) ^ 2 + 1 = (1 : R) ^ 1) ∧ ((1 : R) ^ 2 + 1 = (2 : R) ^ 1) ∧
     ((2 : R) ^ 2 + 1 = (5 : R) ^ 1) ∧ ((4 : R) ^ 2 + 1 = (8 : R) ^ 1)) :=
  ⟨teorema_1374_residuos, motor1_imagen_cuadrados_mas_uno_mod9,
   motor2_fuerza_tres_dvd_x, motor4_maximalidad_y_contraejemplos⟩

#print axioms teorema_1374_residuos
#print axioms motor1_imagen_cuadrados_mas_uno_mod9
#print axioms motor2_fuerza_tres_dvd_x
#print axioms motor3_filtro_completo_sc10
#print axioms motor4_maximalidad_y_contraejemplos
#print axioms teorema_maestro_1374

end Teorema1374ResiduosMod9Verificado
