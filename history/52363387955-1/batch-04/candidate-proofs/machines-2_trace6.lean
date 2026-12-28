import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨7, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨7, .zero, .one, .stay, .right⟩,
  ⟨7, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨7, .one, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨7, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨7, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨7, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(1, true), (1, true), (1, false)]]
def inputBits : List Sym := [.one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 152 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨4, ⟨[.one, .zero, .blank], .blank, [.zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .one], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def Drift (s : Config) : Prop := s.state = 4 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.b.right = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 136 cfg1).state = 4 := by
  have h : Drift cfg1 := by
    unfold Drift
    decide
  have hh := drift_run 136 cfg1 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 152 (initial inputBits) = run m 136 cfg1 :=
    (trace_run_add m 16 136 _).trans (congrArg (run m 136) prefix1)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
