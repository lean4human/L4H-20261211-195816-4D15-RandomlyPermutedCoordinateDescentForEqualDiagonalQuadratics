import Mathlib

noncomputable def wishpool_target_prop : Prop := by
  classical
  exact
    ∃ C : ℝ, 0 < C ∧
      ∀ (n : ℕ), 0 < n →
      ∀ (A : Matrix (Fin n) (Fin n) ℝ), A.det ≠ 0 →
      let H : Matrix (Fin n) (Fin n) ℝ := A.transpose * A
      (∀ i : Fin n, H i i = 1) →
      let normSquared : (Fin n → ℝ) → ℝ :=
        fun v => Finset.univ.sum (fun i : Fin n => (v i) ^ 2)
      let energy : (Fin n → ℝ) → ℝ :=
        fun v => Finset.univ.sum (fun i : Fin n => v i * (H.mulVec v) i)
      ∀ (lambdaMin : ℝ), 0 < lambdaMin →
      IsLeast {q : ℝ | ∃ v : Fin n → ℝ, normSquared v = 1 ∧ energy v = q} lambdaMin →
      let update : (Fin n → ℝ) → Fin n → (Fin n → ℝ) :=
        fun error i j => if j = i then error j - (H.mulVec error) i else error j
      let sweep : Equiv.Perm (Fin n) → (Fin n → ℝ) → (Fin n → ℝ) :=
        fun order error => (List.ofFn (fun i : Fin n => order i)).foldl update error
      let meanSweep : (Fin n → ℝ) → (Fin n → ℝ) :=
        fun error j =>
          ((n.factorial : ℝ)⁻¹) *
            Finset.univ.sum (fun order : Equiv.Perm (Fin n) => sweep order error j)
      ∀ (initialError : Fin n → ℝ) (epsilon : ℝ), 0 < epsilon → epsilon < 1 →
      let expectedError : ℕ → (Fin n → ℝ) :=
        Nat.rec (motive := fun _ => Fin n → ℝ) initialError
          (fun _ priorMean => meanSweep priorMean)
      ∃ k : ℕ,
        (n : ℝ) ^ 2 * (k : ℝ) ≤
          C * (n : ℝ) ^ 2 * lambdaMin⁻¹ * (1 + Real.log (1 / epsilon)) ∧
        Real.sqrt (normSquared (expectedError k)) ≤
          epsilon * Real.sqrt (normSquared initialError)
