import Mathlib.Data.Real.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Finset.Lattice.Union
import Mathlib.Logic.Relation

variable {α : Type} [PartialOrder α]

def LinExt (s : Finset α) : Type :=
  {g : s ≃ Fin s.card // ∀ i j : s, (i : α) < (j : α) → g i < g j}

noncomputable def numLE (s : Finset α) : ℕ := Nat.card (LinExt s)

def Endpoints (s : Finset α) (x y : α) : Prop :=
  x ∈ s ∧ y ∈ s ∧ x ≠ y ∧
  (∀ z ∈ s, ¬ z < x) ∧ (∀ z ∈ s, ¬ y < z)

def Incomp (x y : α) : Prop := ¬ x ≤ y ∧ ¬ y ≤ x

def Separate (s t : Finset α) : Prop :=
  Disjoint s t ∧ ∀ a ∈ s, ∀ b ∈ t, Incomp a b

variable [DecidableEq α]

def sQ (s : Finset α) (x y : α) : Finset α := (s.erase x).erase y

noncomputable def R (s : Finset α) (x y : α) : ℝ :=
  ((numLE s : ℝ) * numLE (sQ s x y)) /
    ((numLE (s.erase x) : ℝ) * numLE (s.erase y))

def FourWithIsolates (s B : Finset α) (x y z w : α) : Prop :=
  s = {x, y, z, w} ∧ s.card = 4 ∧
  (∀ a ∈ s, ∀ b ∈ s, a < b ↔
    (a = x ∧ b = w) ∨ (a = z ∧ b = y) ∨ (a = z ∧ b = w)) ∧
  B.card = 13 ∧ Separate s B ∧ (∀ a ∈ B, ∀ b ∈ B, ¬ a < b)

def wishpool_target_prop : Prop :=
  (∃ (s B : Finset (Fin 17 × Fin 17)) (x y z w : Fin 17 × Fin 17),
    FourWithIsolates s B x y z w) ∧
  ∀ (α : Type) [DecidableEq α] [PartialOrder α]
    (s B : Finset α) (x y z w : α), FourWithIsolates s B x y z w →
    Endpoints (s ∪ B) x y ∧ Incomp x y ∧
    R s x y = 5 / 4 ∧ R (s ∪ B) x y = 255 / 256 ∧ R (s ∪ B) x y < 1
