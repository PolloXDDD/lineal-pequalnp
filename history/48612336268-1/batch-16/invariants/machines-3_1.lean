import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩]⟩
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
