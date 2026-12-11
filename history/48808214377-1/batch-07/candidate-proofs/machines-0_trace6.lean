import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩]⟩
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
def cfg1 : Config := ⟨4, ⟨[.zero, .zero], .zero, [.zero, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .blank, .zero, .blank, .blank, .blank, .zero], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨4, ⟨[], .blank, [.zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .blank, .blank, .zero], .blank, []⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def Drift (s : Config) : Prop := s.state = 4 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.a.left = [] ∧ s.b.right = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, haempty, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, haempty, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 600 cfg2).state = 4 := by
  have h : Drift cfg2 := by
    unfold Drift
    decide
  have hh := drift_run 600 cfg2 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 632 (initial inputBits) = run m 600 cfg2 :=
    (trace_run_add m 32 600 _).trans (congrArg (run m 600) prefix2)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
