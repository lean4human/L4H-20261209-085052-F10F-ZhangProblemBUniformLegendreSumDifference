import Mathlib

open scoped BigOperators

/-- The Legendre character sum in Zhang's equation (2), over the nonzero residues. -/
def ZhangQuestionB.characterSum (p : ℕ) [Fact p.Prime] (f : Polynomial ℤ) : ℤ :=
  ∑ x ∈ Finset.Ico 1 p, legendreSym p (f.eval (x : ℤ))

/-- The two Legendre-symbol functions differ somewhere on the summation interval. -/
def ZhangQuestionB.fundamentallyDifferent (p : ℕ) [Fact p.Prime]
    (f g : Polynomial ℤ) : Prop :=
  ∃ x ∈ Finset.Ico 1 p, legendreSym p (f.eval (x : ℤ)) ≠ legendreSym p (g.eval (x : ℤ))

/-- Zhang's Problem (B), arXiv:2506.17235v1, §1, p. 3, equation (2). -/
def wishpool_target_prop : Prop :=
  ∃ c : ℤ, Set.Infinite {fg : Polynomial ℤ × Polynomial ℤ |
    ∀ (p : ℕ) (hp : p.Prime), p ≠ 2 →
      haveI : Fact p.Prime := ⟨hp⟩
      ZhangQuestionB.fundamentallyDifferent p fg.1 fg.2 ∧
        ZhangQuestionB.characterSum p fg.1 - ZhangQuestionB.characterSum p fg.2 = c}
