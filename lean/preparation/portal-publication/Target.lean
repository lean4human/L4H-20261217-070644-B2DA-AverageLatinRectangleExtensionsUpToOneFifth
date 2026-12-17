import Mathlib

def GodsilMcKay.LatinRectangle (k n : ℕ) :=
  { A : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (A i)) ∧ (∀ j, Function.Injective (fun i => A i j)) }

noncomputable def GodsilMcKay.latinRectangleCount (k n : ℕ) : ℕ :=
  Nat.card (GodsilMcKay.LatinRectangle k n)

noncomputable def GodsilMcKay.averageExtensionCount (k n : ℕ) : ℝ :=
  (GodsilMcKay.latinRectangleCount (k + 1) n : ℝ) /
    (GodsilMcKay.latinRectangleCount k n : ℝ)

noncomputable def GodsilMcKay.averageExtensionExponent (x y : ℝ) : ℝ :=
  x / (2 * y) +
    x * (3 * x - 1) / (6 * y ^ 2) +
    x * (2 * x ^ 2 - 1) / (4 * y ^ 3) +
    x * (30 * x ^ 3 + 10 * x ^ 2 - 15 * x - 13) / (60 * y ^ 4) +
    x * (6 * x ^ 4 + 4 * x ^ 3 - 2 * x ^ 2 - 9 * x + 3) / (12 * y ^ 5)

noncomputable def GodsilMcKay.averageExtensionPowerBase (x y : ℝ) : ℝ :=
  1 - x / y + x / (2 * y ^ 2) - x / (6 * y ^ 3) +
    x * (7 * x - 6) / (24 * y ^ 4) +
    x * (35 * x ^ 2 - 10 * x - 26) / (120 * y ^ 5) +
    x * (210 * x ^ 3 + 75 * x ^ 2 - 464 * x + 180) / (720 * y ^ 6)

/-- Godsil and McKay, Conjecture A, the Theorem 6.4 clause. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
    ∀ n k : ℕ, 0 < n → N ≤ n → 5 * k ≤ n →
      let x : ℝ := (k : ℝ)
      let y : ℝ := (n : ℝ)
      let average := GodsilMcKay.averageExtensionCount k n
      (∃ exponentError : ℝ,
        |exponentError| ≤ C * x ^ 6 / y ^ 6 ∧
        average = (n.factorial : ℝ) * (1 - x / y) ^ n *
          Real.exp (GodsilMcKay.averageExtensionExponent x y + exponentError)) ∧
      (∃ baseError : ℝ,
        |baseError| ≤ C * x ^ 6 / y ^ 7 ∧
        0 ≤ GodsilMcKay.averageExtensionPowerBase x y + baseError ∧
        average = (n.factorial : ℝ) *
          (GodsilMcKay.averageExtensionPowerBase x y + baseError) ^ n)
