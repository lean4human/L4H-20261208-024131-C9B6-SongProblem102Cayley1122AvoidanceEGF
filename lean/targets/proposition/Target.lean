import Mathlib.Algebra.Field.Rat
import Mathlib.Data.Fin.VecNotation
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.WellKnown

open scoped Polynomial
open PowerSeries

/-- Positions and letters are represented by zero-based indices.
An occurrence preserves the strict order and equalities of the letters of 1122. -/
def song1122Contains {n k : ℕ} (w : Fin n → Fin k) : Prop :=
  let pattern : Fin 4 → Fin 2 := ![0, 0, 1, 1]
  ∃ positions : Fin 4 → Fin n, StrictMono positions ∧
    ∀ i j : Fin 4, i < j →
      ((w (positions i) < w (positions j) ↔ pattern i < pattern j) ∧
       (w (positions i) = w (positions j) ↔ pattern i = pattern j))

/-- The alphabet of size `k` is used exactly when the word is surjective. -/
noncomputable def song1122Count (n : ℕ) : ℕ :=
  Nat.card {w : Σ k : ℕ, Fin n → Fin k // Function.Surjective w.2 ∧ ¬ song1122Contains w.2}

/-- Integral from zero to one in the polynomial variable. The primitive vanishes at
zero and sends `a * u^m` to `a / (m+1) * u^(m+1)`. -/
noncomputable def song1122Integral (p : ℚ[X]) : ℚ :=
  let primitive := p.sum fun m a =>
    Polynomial.monomial (m + 1) (a * algebraMap ℚ ℚ (m + 1 : ℚ)⁻¹)
  primitive.eval 1 - primitive.eval 0

noncomputable def song1122AvoidanceEGF : PowerSeries ℚ :=
  PowerSeries.mk fun n => (song1122Count n : ℚ) / n.factorial

/-- The coefficientwise integral of `x / (1 - x - x² * u * (1-u))`. -/
noncomputable def song1122SeriesIntegral : PowerSeries ℚ :=
  PowerSeries.mk fun n =>
    song1122Integral (coeff n (X * invOfUnit
      (1 - X - X ^ 2 * C (Polynomial.X * (1 - Polynomial.X) : ℚ[X])) 1))

noncomputable def song1122ClosedEGF : PowerSeries ℚ :=
  C (1 / 2 : ℚ) *
    (1 + (invOneSubPow ℚ 1).val *
      (exp ℚ).subst ((1 - X * C (1 / 2 : ℚ)) * song1122SeriesIntegral))

/-- The equality includes degree zero and hence the empty word. -/
def wishpool_target_prop : Prop :=
  song1122AvoidanceEGF = song1122ClosedEGF
