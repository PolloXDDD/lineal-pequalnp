import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩]⟩
def reachable : List Nat := [0, 1, 2, 3, 4, 5, 6]
theorem initial_invariant (bits : List Sym) : (initial bits).state ∈ reachable := by simp [initial, reachable]
theorem step_invariant (s : Config) (hs : s.state ∈ reachable) : (step m s).state ∈ reachable := by
  cases s with
  | mk st a b =>
    simp [reachable] at hs
    rcases hs with h0 | h1 | h2 | h3 | h4 | h5 | h6
    all_goals subst st
    all_goals cases ha : a.head <;> cases hb : b.head <;> simp [step, m, Sym.idx, ha, hb, reachable]
theorem run_invariant (n : Nat) (s : Config) (hs : s.state ∈ reachable) : (run m n s).state ∈ reachable := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (step_invariant s hs)
#print axioms initial_invariant
#print axioms step_invariant
#print axioms run_invariant
