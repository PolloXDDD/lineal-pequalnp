import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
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
