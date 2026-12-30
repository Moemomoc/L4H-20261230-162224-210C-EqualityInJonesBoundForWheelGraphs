import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.CycleGraph

-- Definitions adapted from @pyaf, Open Math Agents, statements/opg-jones-conjecture.lean
def HasCyclePacking {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ c : Fin k → Σ v : V, G.Walk v v,
    (∀ i, (c i).2.IsCycle) ∧
    ∀ i j, i ≠ j → ∀ v, v ∈ (c i).2.support → v ∉ (c j).2.support

noncomputable def cyclePackingNumber {V : Type} (G : SimpleGraph V) : ℕ :=
  sSup {k | HasCyclePacking G k}

noncomputable def feedbackVertexNumber {V : Type} (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ X : Finset V, X.card = k ∧ (G.induce ((X : Set V)ᶜ)).IsAcyclic}

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∀ G : SimpleGraph (Option (Fin n)),
    (∀ i, G.Adj none (some i)) →
    (∀ i j, G.Adj (some i) (some j) ↔ (SimpleGraph.cycleGraph n).Adj i j) →
    cyclePackingNumber G = 1 ∧ feedbackVertexNumber G = 2
