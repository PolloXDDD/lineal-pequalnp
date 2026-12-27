import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨7, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨7, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨7, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨7, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨7, .zero, .zero, .stay, .right⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨7, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨7, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩]⟩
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
