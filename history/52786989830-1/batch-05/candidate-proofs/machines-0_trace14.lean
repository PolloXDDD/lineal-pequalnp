import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨7, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨7, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨7, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨7, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨7, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩]⟩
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
def cfg1 : Config := ⟨2, ⟨[], .blank, [.one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def Drift (s : Config) : Prop := s.state = 2 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.b.right = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 616 cfg1).state = 2 := by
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
