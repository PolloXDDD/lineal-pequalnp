import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩]⟩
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
