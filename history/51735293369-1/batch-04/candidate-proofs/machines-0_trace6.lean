import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨7, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨7, .one, .one, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨7, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨7, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(0, false), (1, true), (0, true)], [], [], [(0, false), (2, true)], [(1, true)], [(0, true), (2, false), (1, false)], [], [(2, false), (0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 632 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨5, ⟨[], .blank, [.blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def Drift (s : Config) : Prop := s.state = 5 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.a.left = [] ∧ s.b.left = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, haempty, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, haempty, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 616 cfg1).state = 5 := by
  have h : Drift cfg1 := by
    unfold Drift
    decide
  have hh := drift_run 616 cfg1 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 632 (initial inputBits) = run m 616 cfg1 :=
    (trace_run_add m 16 616 _).trans (congrArg (run m 616) prefix1)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
