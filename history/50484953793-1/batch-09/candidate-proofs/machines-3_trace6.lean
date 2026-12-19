import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨7, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨7, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨7, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨7, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨7, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨7, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨7, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨7, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩]⟩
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
def cfg1 : Config := ⟨5, ⟨[.blank], .one, [.zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def Drift (s : Config) : Prop := s.state = 5 ∧ s.a.head = .one ∧ s.b.head = .blank ∧ s.b.left = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 864 cfg1).state = 5 := by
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
