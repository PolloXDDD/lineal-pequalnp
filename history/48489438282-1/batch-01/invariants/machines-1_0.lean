import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def reachable : List Nat := [0, 1, 2, 3, 4]
theorem initial_invariant (bits : List Sym) : (initial bits).state ∈ reachable := by simp [initial, reachable]
theorem step_invariant (s : Config) (hs : s.state ∈ reachable) : (step m s).state ∈ reachable := by
  cases s with
  | mk st a b =>
    simp [reachable] at hs
    rcases hs with h0 | h1 | h2 | h3 | h4
    all_goals subst st
    all_goals cases ha : a.head <;> cases hb : b.head <;> simp [step, m, Sym.idx, ha, hb, reachable]
theorem run_invariant (n : Nat) (s : Config) (hs : s.state ∈ reachable) : (run m n s).state ∈ reachable := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (step_invariant s hs)
#print axioms initial_invariant
#print axioms step_invariant
#print axioms run_invariant
