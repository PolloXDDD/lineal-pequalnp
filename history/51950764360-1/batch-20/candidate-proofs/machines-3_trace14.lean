import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩]⟩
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
def cfg1 : Config := ⟨2, ⟨[.blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .one, [.one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨2, ⟨[.blank, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .zero, [.one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨2, ⟨[.zero, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .one, [.one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨2, ⟨[.zero, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .one, [.one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨2, ⟨[.blank, .blank, .blank, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .one, [.one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨2, ⟨[.blank, .blank, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .blank, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .one, [.one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨2, ⟨[.zero, .zero, .zero, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .blank, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .zero, .blank, .zero, .blank, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank], .blank, []⟩, ⟨[], .blank, [.blank, .blank, .blank, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one]⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def Drift (s : Config) : Prop := s.state = 2 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.b.left = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 768 cfg7).state = 2 := by
  have h : Drift cfg7 := by
    unfold Drift
    decide
  have hh := drift_run 768 cfg7 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 880 (initial inputBits) = run m 768 cfg7 :=
    (trace_run_add m 112 768 _).trans (congrArg (run m 768) prefix7)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
