import Mathlib

-- The cycle predicate uses the walk representation of Formal Conjectures' Erdos585.
-- Copyright 2026 The Formal Conjectures Authors. SPDX-License-Identifier: Apache-2.0
def erdos585HasCyclePair (n : ℕ) (G : SimpleGraph (Fin n)) : Prop :=
  ∃ (u v : Fin n) (p : G.Walk u u) (q : G.Walk v v),
    p.IsCycle ∧ q.IsCycle ∧
      {w | w ∈ p.support} = {w | w ∈ q.support} ∧ List.Disjoint p.edges q.edges

def wishpool_target_prop : Prop :=
  ∃ (C : ℝ) (N : ℕ), 0 < C ∧ 0 < N ∧
    ∀ (n : ℕ), N ≤ n → ∀ (G : SimpleGraph (Fin n)),
      C * (n : ℝ) * Real.log (Real.log (n : ℝ)) ≤ (G.edgeSet.ncard : ℝ) →
        erdos585HasCyclePair n G
