import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨7, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨7, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨7, .one, .one, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨7, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨7, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨7, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩]⟩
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
def cfg1 : Config := ⟨6, ⟨[], .blank, [.zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def Drift (s : Config) : Prop := s.state = 6 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.a.left = [] ∧ s.b.left = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, haempty, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, haempty, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 864 cfg1).state = 6 := by
  have h : Drift cfg1 := by
    unfold Drift
    decide
  have hh := drift_run 864 cfg1 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 880 (initial inputBits) = run m 864 cfg1 :=
    (trace_run_add m 16 864 _).trans (congrArg (run m 864) prefix1)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
