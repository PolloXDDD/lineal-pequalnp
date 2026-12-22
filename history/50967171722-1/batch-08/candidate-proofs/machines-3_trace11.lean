import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨7, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨7, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨7, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨7, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨7, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨7, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨7, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(2, true)], [(1, false), (1, true)], [(2, true), (1, true), (2, true)], [(1, false), (2, false)], [], [], [], [(2, false), (2, false)], [(0, false)], [(0, true)], [(2, true), (1, true), (1, false)], [(2, false), (1, true), (1, false)], [], [(1, true), (2, true), (2, true)], [(0, true)], [(1, true), (0, true), (1, true)], [(0, true), (1, true)], [(0, false), (0, true), (1, false)], [(2, false), (2, false)], [(1, false), (1, true), (0, true)], [(2, false)], [(0, true), (0, false)], [(1, true)], []]
def inputBits : List Sym := [.one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 2168 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨7, ⟨[.zero, .one, .zero, .one, .zero, .one], .zero, [.one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def Drift (s : Config) : Prop := s.state = 7 ∧ s.a.head = .zero ∧ s.b.head = .blank ∧ s.b.left = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 2152 cfg1).state = 7 := by
  have h : Drift cfg1 := by
    unfold Drift
    decide
  have hh := drift_run 2152 cfg1 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 2168 (initial inputBits) = run m 2152 cfg1 :=
    (trace_run_add m 16 2152 _).trans (congrArg (run m 2152) prefix1)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
