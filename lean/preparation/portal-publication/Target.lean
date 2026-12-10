import Mathlib

open scoped BigOperators

private abbrev A333886Index := Fin 4
private abbrev A333886Perm := Equiv.Perm A333886Index
private abbrev A333886Matrix := A333886Index → A333886Index → ℕ

private def a333886Margins (n : ℕ) (A : A333886Matrix) : Prop :=
  (∀ i, ∑ j, A i j = n) ∧ (∀ j, ∑ i, A i j = n)

abbrev A333886TargetMargin (n : ℕ) := {A : A333886Matrix // a333886Margins n A}

private def a333886Relabel (p q : A333886Perm) (A : A333886Matrix) : A333886Matrix :=
  fun i j => A (p i) (q j)

private theorem a333886RelabelMargins {n : ℕ} (A : A333886TargetMargin n)
    (p q : A333886Perm) : a333886Margins n (a333886Relabel p q A.val) := by
  constructor
  · intro i
    exact (Equiv.sum_comp q (A.val (p i))).trans (A.property.1 (p i))
  · intro j
    exact (Equiv.sum_comp p (fun i => A.val i (q j))).trans (A.property.2 (q j))

-- The two permutations act independently on rows and columns.
local instance a333886TargetAction (n : ℕ) :
    MulAction (A333886Perm × A333886Perm) (A333886TargetMargin n) where
  smul g A := ⟨a333886Relabel g.1.symm g.2.symm A.val, a333886RelabelMargins A _ _⟩
  one_smul A := rfl
  mul_smul g h A := by
    apply Subtype.ext
    funext i j
    rfl

abbrev A333886TargetOrbit (n : ℕ) :=
  Quotient (MulAction.orbitRel (A333886Perm × A333886Perm) (A333886TargetMargin n))

noncomputable def a333886TargetNumerator : PowerSeries ℚ :=
  let x : PowerSeries ℚ := PowerSeries.X
  1 - 2*x + 4*x^2 - x^3 + 9*x^4 + x^5 + 12*x^6 + 6*x^8 - x^9 + x^10

noncomputable def a333886TargetDenominator : PowerSeries ℚ :=
  let x : PowerSeries ℚ := PowerSeries.X
  (1 - x)^3 * (1 - x^2) * (1 - x^3)^2 * (1 - x^4)

noncomputable def a333886TargetSeries : PowerSeries ℚ :=
  a333886TargetNumerator * PowerSeries.invOfUnit a333886TargetDenominator 1

-- Each orbit contributes once if it has a symmetric representative.
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (Nat.card {ω : A333886TargetOrbit n // ∃ B : A333886TargetMargin n,
      Quotient.mk _ B = ω ∧ ∀ i j : Fin 4, B.val i j = B.val j i} : ℚ) =
      PowerSeries.coeff n a333886TargetSeries
