import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Combinatorics.SimpleGraph.Maps
import Mathlib.Data.Finsupp.Multiset
import Mathlib.Data.Fintype.Perm
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open Finset MvPolynomial
open scoped BigOperators

/-- The loopless star with `l` leaves and center zero. -/
noncomputable def EaglesStarProblem.star (l : ℕ) : SimpleGraph (Fin (l + 1)) :=
  (⊤ : SimpleGraph Bool).comap fun i => decide (i = 0)

/-- Sum over all homomorphisms and bijective labelings of the target. -/
noncomputable def EaglesStarProblem.finiteLabelSum {V : Type} [Fintype V] (G : SimpleGraph V)
    (l : ℕ) : MvPolynomial (Fin (l + 1)) ℚ := by
  classical
  letI := Fintype.ofFinite (G →g EaglesStarProblem.star l)
  exact ∑ f : G →g EaglesStarProblem.star l, ∑ π : Equiv.Perm (Fin (l + 1)),
    ∏ v, X (π (f v))

/-- Place the positive parts of a partition on distinct variables, with zero padding. -/
noncomputable def EaglesStarProblem.representative {n m : ℕ} (p : n.Partition)
    (_h : p.parts.card ≤ m) : Fin m →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm fun i =>
    if hi : i.val < p.parts.toList.length then p.parts.toList[i.val] else 0

/-- Lift the ordinary monomial coefficients, assigning zero to lengths beyond the target. -/
noncomputable def EaglesStarProblem.chromatic {V : Type} [Fintype V] (G : SimpleGraph V) (l : ℕ) :
    MvPolynomial (Fin (Fintype.card V)) ℚ :=
  ∑ p : (Fintype.card V).Partition,
    C (if h : p.parts.card ≤ l + 1 then
      (EaglesStarProblem.finiteLabelSum G l).coeff (EaglesStarProblem.representative p h)
      else 0) * msymm (Fin (Fintype.card V)) ℚ p

/-- The rational power-sum expansion has a common weak sign after applying omega. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (l : ℕ), 1 ≤ l →
    ∃ b : (Fintype.card V).Partition → ℚ,
      (∑ p, C (b p) * psumPart (Fin (Fintype.card V)) ℚ p) =
        EaglesStarProblem.chromatic G l ∧
      ((∀ p, 0 ≤ (-1 : ℚ) ^ (Fintype.card V - p.parts.card) * b p) ∨
       (∀ p, (-1 : ℚ) ^ (Fintype.card V - p.parts.card) * b p ≤ 0))

