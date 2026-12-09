import Mathlib

open scoped BigOperators

/-- Extra nodes of a labelled Ferrers diagram after deleting the origin and unit vectors.
A multiset records how many times each labelled coordinate occurs in the node. -/
noncomputable def MeeussenHermiteColumn.idealCount (r m : ℕ) : ℕ :=
  Nat.card {D : Finset (Multiset (Fin r)) //
    D.card = m ∧
      ∀ x ∈ D, 2 ≤ x.card ∧ ∀ y ≤ x, 2 ≤ y.card → y ∈ D}

/-- Equation (3.1), extended by zero beyond the row. -/
noncomputable def MeeussenHermiteColumn.alpha
    (rows : ℕ → Polynomial ℚ) (m z : ℕ) : ℚ :=
  if z ≤ 2 * m then (rows m).coeff (2 * m - z) else 0

/-- The first column of the inverse transform in equation (3.4). -/
noncomputable def MeeussenHermiteColumn.beta (rows : ℕ → Polynomial ℚ) (n : ℕ) : ℚ :=
  ∑ m ∈ Finset.range (n + 1),
    (-1 : ℚ) ^ (m + n) * (n.choose m : ℚ) * MeeussenHermiteColumn.alpha rows m n

/-- The physicists' Hermite polynomials in the finite coefficient convention. -/
noncomputable def MeeussenHermiteColumn.hermite (n : ℕ) : Polynomial ℚ :=
  ∑ k ∈ Finset.range (n / 2 + 1), Polynomial.monomial (n - 2 * k)
    ((-1 : ℚ) ^ k * n.factorial * 2 ^ (n - 2 * k) /
      (k.factorial * (n - 2 * k).factorial))

/-- Meeussen's Conjecture 3.3, using the polynomial rows determined by (3.1). -/
def wishpool_target_prop : Prop :=
  ∃ rows : ℕ → Polynomial ℚ,
    (∀ m r : ℕ, (rows m).eval (r : ℚ) =
      2 ^ m * (m.factorial : ℚ) * (MeeussenHermiteColumn.idealCount r m : ℚ)) ∧
    (∀ m : ℕ, (rows m).natDegree ≤ 2 * m) ∧
    ∀ n : ℕ, MeeussenHermiteColumn.beta rows n =
      (MeeussenHermiteColumn.hermite n).eval (1 / 2)
