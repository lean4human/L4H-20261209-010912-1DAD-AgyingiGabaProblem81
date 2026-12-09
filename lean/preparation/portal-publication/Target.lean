import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Logic.Function.Iterate
import Mathlib.Order.Bounds.Basic

open Set

universe u

/-- The partial order is the zero-distance relation. Its antisymmetry is the T₀ condition. -/
structure AgyingiGabaProblem81.Space (X : Type u) [PartialOrder X] where
  d : X → X → ℝ
  nonneg : ∀ x y, 0 ≤ d x y
  triangle : ∀ x y z, d x z ≤ d x y + d y z
  zero_iff : ∀ x y, d x y = 0 ↔ x ≤ y
  hyperconvex : ∀ (S : Set (X × ℝ × ℝ)),
    (∀ p ∈ S, 0 ≤ p.2.1 ∧ 0 ≤ p.2.2) →
    (∀ p ∈ S, ∀ q ∈ S, d p.1 q.1 ≤ p.2.1 + q.2.2) →
    ∃ z, ∀ p ∈ S, d p.1 z ≤ p.2.1 ∧ d z p.1 ≤ p.2.2

variable {X : Type u} [PartialOrder X] (Q : AgyingiGabaProblem81.Space X)

def AgyingiGabaProblem81.Space.Bounded : Prop :=
  ∃ M : ℝ, ∀ x y, Q.d x y ≤ M

def AgyingiGabaProblem81.Space.LeftKCauchy (x : ℕ → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, ∀ m ≥ n, Q.d (x n) (x m) < ε

def AgyingiGabaProblem81.Space.SymmConverges (x : ℕ → X) (s : X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, Q.d (x n) s < ε ∧ Q.d s (x n) < ε

/-- The sequential formulation given in the preliminaries. -/
def AgyingiGabaProblem81.Space.SmythComplete : Prop :=
  ∀ x : ℕ → X, Q.LeftKCauchy x → ∃ s, Q.SymmConverges x s

def AgyingiGabaProblem81.Space.Nonexpansive (T : X → X) : Prop :=
  ∀ x y, Q.d (T x) (T y) ≤ Q.d x y

/-- The reverse tail-distance condition for an increasing sequence. -/
def AgyingiGabaProblem81.Space.OrderCauchy (x : ℕ → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, ∀ m ≥ n, Q.d (x m) (x n) < ε

/-- Agyingi and Gaba, arXiv:2611.32417v2, Problem 8.1. -/
def wishpool_target_prop : Prop :=
  ∀ {X : Type u} [PartialOrder X] (Q : AgyingiGabaProblem81.Space X),
    Q.Bounded → ¬ Q.SmythComplete →
      ∃ (b : X) (T : X → X) (s : X),
        (∀ x, b ≤ x) ∧ Q.Nonexpansive T ∧
        IsLUB (range fun n : ℕ => T^[n] b) s ∧
        ¬ Q.OrderCauchy (fun n : ℕ => T^[n] b) ∧ T s ≠ s
