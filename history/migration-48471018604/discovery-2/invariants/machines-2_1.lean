import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨7, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨7, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨7, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨7, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨7, .blank, .zero, .left, .left⟩,
  ⟨7, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨7, .zero, .blank, .right, .right⟩]⟩
def reachable : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
theorem initial_invariant (bits : List Sym) : (initial bits).state ∈ reachable := by simp [initial, reachable]
theorem step_invariant (s : Config) (hs : s.state ∈ reachable) : (step m s).state ∈ reachable := by
  cases s with
  | mk st a b =>
    simp [reachable] at hs
    rcases hs with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7
    all_goals subst st
    all_goals cases ha : a.head <;> cases hb : b.head <;> simp [step, m, Sym.idx, ha, hb, reachable]
theorem run_invariant (n : Nat) (s : Config) (hs : s.state ∈ reachable) : (run m n s).state ∈ reachable := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (step_invariant s hs)
#print axioms initial_invariant
#print axioms step_invariant
#print axioms run_invariant
