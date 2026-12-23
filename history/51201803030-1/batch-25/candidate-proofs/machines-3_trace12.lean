import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨7, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(3, false), (0, false), (5, false)], [(2, false), (2, false)], [(2, true)], [(1, false), (2, false)], [], [(1, false), (2, true), (5, true)], [(1, true), (5, true), (0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 880 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def Drift (s : Config) : Prop := s.state = 2 ∧ s.a.head = .one ∧ s.b.head = .blank ∧ s.b.right = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 880 cfg0).state = 2 := by
  have h : Drift cfg0 := by
    unfold Drift
    decide
  have hh := drift_run 880 cfg0 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 880 (initial inputBits) = run m 880 cfg0 :=
    (trace_run_add m 0 880 _).trans (congrArg (run m 880) prefix0)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
