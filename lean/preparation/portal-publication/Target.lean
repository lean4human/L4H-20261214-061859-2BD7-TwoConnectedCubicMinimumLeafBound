import Mathlib

open SimpleGraph

def graphCubic {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ v : Fin n, (G.neighborSet v).ncard = 3

def graphKConnected {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : Prop :=
  k < n ∧ ∀ S : Finset (Fin n), S.card < k →
    (G.induce ((S : Set (Fin n))ᶜ)).Connected

noncomputable def graphLeafCount {n : ℕ} (T : SimpleGraph (Fin n)) : ℕ := by
  classical
  exact (Finset.univ.filter (fun v => (T.neighborSet v).ncard = 1)).card

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 14 ≤ n → graphCubic G → graphKConnected G 2 →
    ∃ T : SimpleGraph (Fin n), T ≤ G ∧ T.IsTree ∧ 85 * graphLeafCount T ≤ 13 * n
