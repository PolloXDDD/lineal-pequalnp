import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨7, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨7, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨7, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨7, .one, .one, .right, .right⟩,
  ⟨7, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩]⟩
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
