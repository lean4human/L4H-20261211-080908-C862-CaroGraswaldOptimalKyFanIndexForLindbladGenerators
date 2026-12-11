import Mathlib

def wishpool_target_prop : Prop :=
  let admissible : ℕ → ℕ → Prop := fun d k =>
    k ≤ d * d ∧
      ∀ jump : Fin d → Fin d → ℂ,
        let identityEntry : Fin d → Fin d → ℂ :=
          fun row column => if row = column then 1 else 0
        let gram : Fin d → Fin d → ℂ :=
          fun row column =>
            Finset.univ.sum fun a : Fin d => star (jump a row) * jump a column
        let frobeniusSquared : ℝ :=
          Finset.univ.sum fun row : Fin d =>
            Finset.univ.sum fun column : Fin d => Complex.normSq (jump row column)
        let hermitianPart : (Fin d × Fin d) → (Fin d × Fin d) → ℂ :=
          fun row column =>
            star (jump row.1 column.1) * jump row.2 column.2
              + jump column.1 row.1 * star (jump column.2 row.2)
              - identityEntry row.1 column.1 * gram row.2 column.2
              - star (gram row.1 column.1) * identityEntry row.2 column.2
        let orthonormal : (Fin k → (Fin d × Fin d) → ℂ) → Prop :=
          fun frame =>
            ∀ a b : Fin k,
              (Finset.univ.sum fun row : Fin d × Fin d =>
                star (frame a row) * frame b row) = (if a = b then 1 else 0)
        ∀ u v : Fin k → (Fin d × Fin d) → ℂ,
          orthonormal u → orthonormal v →
            (Finset.univ.sum fun a : Fin k =>
              Complex.re (Finset.univ.sum fun row : Fin d × Fin d =>
                Finset.univ.sum fun column : Fin d × Fin d =>
                  star (u a row) * hermitianPart row column * v a column)) ≤
              2 * (d : ℝ) * frobeniusSquared
  ∃ cutoff : ℕ → ℕ, Computable cutoff ∧
    ∀ d : ℕ, 0 < d → IsGreatest {k : ℕ | admissible d k} (cutoff d)
