import Mathlib

open scoped BigOperators ComplexOrder

abbrev BluhmFreePolytopeTuple (g n : ℕ) := Fin g → Matrix (Fin n) (Fin n) ℂ

/-- The scalar polytope defined by the rows of the diagonal monic pencil. -/
def bluhmFreePolytopeScalar {g d : ℕ} (a : Fin d → Fin g → ℝ)
    (x : Fin g → ℝ) : Prop :=
  ∀ r : Fin d, (∑ i, a r i * x i) ≤ 1

/-- A coordinate bound for the scalar polytope gives a uniform bound on all levels. -/
def bluhmFreePolytopeBounded {g d : ℕ} (a : Fin d → Fin g → ℝ) : Prop :=
  ∃ R : ℝ, 0 ≤ R ∧
    ∀ x : Fin g → ℝ, bluhmFreePolytopeScalar a x → ∀ i, |x i| ≤ R

/-- The complex level of the free polytope. Each row gives one diagonal block. -/
def bluhmFreePolytopeLevel {g d n : ℕ} (a : Fin d → Fin g → ℝ)
    (X : BluhmFreePolytopeTuple g n) : Prop :=
  (∀ i, (X i).IsHermitian) ∧
    ∀ r : Fin d, ((1 : Matrix (Fin n) (Fin n) ℂ) -
      ∑ i, (a r i : ℂ) • X i).PosSemidef

/-- The level of the maximal matrix convex set over the classical polar. -/
def bluhmFreePolytopeDualLevel {g d m : ℕ} (a : Fin d → Fin g → ℝ)
    (Y : BluhmFreePolytopeTuple g m) : Prop :=
  (∀ i, (Y i).IsHermitian) ∧
    ∀ x : Fin g → ℝ, bluhmFreePolytopeScalar a x →
      ((1 : Matrix (Fin m) (Fin m) ℂ) -
        ∑ i, (x i : ℂ) • Y i).PosSemidef

/-- The sum of the Kronecker products, indexed by pairs of matrix indices. -/
noncomputable def bluhmFreePolytopeTensorSum {g n m : ℕ}
    (X : BluhmFreePolytopeTuple g n) (Y : BluhmFreePolytopeTuple g m) :
    Matrix (Fin n × Fin m) (Fin n × Fin m) ℂ :=
  fun p q => ∑ i, X i p.1 q.1 * Y i p.2 q.2

def bluhmFreePolytopeUnitVector {n m : ℕ} (v : Fin n × Fin m → ℂ) : Prop :=
  (∑ p, Complex.normSq (v p)) = 1

/-- On unit vectors this is the Rayleigh quotient of the tensor sum. -/
noncomputable def bluhmFreePolytopeRayleigh {g n m : ℕ}
    (X : BluhmFreePolytopeTuple g n) (Y : BluhmFreePolytopeTuple g m)
    (v : Fin n × Fin m → ℂ) : ℝ :=
  (∑ p, ∑ q, star (v p) * bluhmFreePolytopeTensorSum X Y p q * v q).re

def bluhmFreePolytopeTensorUpperBound {g n m : ℕ} (t : ℝ)
    (X : BluhmFreePolytopeTuple g n) (Y : BluhmFreePolytopeTuple g m) : Prop :=
  ((t : ℂ) • (1 : Matrix (Fin n × Fin m) (Fin n × Fin m) ℂ) -
    bluhmFreePolytopeTensorSum X Y).PosSemidef

/-- Bluhm, Evert, Klep, Magron and Nechita, Section 3.3.1 and equation (14). -/
def wishpool_target_prop : Prop :=
  ∀ (g d : ℕ), 0 < d → ∀ a : Fin d → Fin g → ℝ, bluhmFreePolytopeBounded a →
    ∃ (n m : ℕ), 0 < n ∧ 0 < m ∧
      ∃ (X : BluhmFreePolytopeTuple g n) (Y : BluhmFreePolytopeTuple g m),
        bluhmFreePolytopeLevel a X ∧ bluhmFreePolytopeDualLevel a Y ∧
          ∃ v : Fin n × Fin m → ℂ, bluhmFreePolytopeUnitVector v ∧
            ∀ (n' m' : ℕ), 0 < n' → 0 < m' →
              ∀ (X' : BluhmFreePolytopeTuple g n') (Y' : BluhmFreePolytopeTuple g m'),
                bluhmFreePolytopeLevel a X' → bluhmFreePolytopeDualLevel a Y' →
                  bluhmFreePolytopeTensorUpperBound (bluhmFreePolytopeRayleigh X Y v) X' Y'
