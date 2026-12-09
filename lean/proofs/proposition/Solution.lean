-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.MeeussenHermite.RowPolynomial

open D5.S3.Combinatorics.MeeussenHermite (IsExtraIdeal coordinateIdealEquiv idealCount rowPolynomial rowPolynomial_eval
  rowPolynomial_degree result)
open D5.S3.Analytic.Polynomial.HermiteSignedMode (physicistsHermite)

private theorem countAgreement (r m : ℕ) :
    MeeussenHermiteColumn.idealCount r m = idealCount r m := by
  let reorder :
      {D : Finset (Multiset (Fin r)) // D.card = m ∧ IsExtraIdeal D} ≃
      {D : Finset (Multiset (Fin r)) // IsExtraIdeal D ∧ D.card = m} :=
    { toFun := fun D => ⟨D.val, D.property.2, D.property.1⟩
      invFun := fun D => ⟨D.val, D.property.2, D.property.1⟩
      left_inv := fun _ => Subtype.ext rfl
      right_inv := fun _ => Subtype.ext rfl }
  exact Nat.card_congr (reorder.trans (coordinateIdealEquiv r m).symm)

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨rowPolynomial, ?_, rowPolynomial_degree, ?_⟩
  · intro m r
    rw [countAgreement r m]
    exact rowPolynomial_eval m r
  · intro n
    simpa only [MeeussenHermiteColumn.beta, MeeussenHermiteColumn.alpha,
      MeeussenHermiteColumn.hermite, D5.S3.Combinatorics.MeeussenHermite.beta,
      D5.S3.Combinatorics.MeeussenHermite.alpha, physicistsHermite] using result n
