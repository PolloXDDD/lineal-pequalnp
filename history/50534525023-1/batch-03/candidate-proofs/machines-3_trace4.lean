import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨17, [
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(0, false)], [(0, false), (0, true)], [(0, true), (2, false)], [(3, false)], [(3, false), (0, true), (1, false)], [(2, true), (1, true), (1, true)], [(0, false), (0, false), (0, true)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 134 * (encode f).length + 0 = 13132 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨0, ⟨[], .blank, [.zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 13132 (initial inputBits) = cfg1 := by
  calc
    run m 13132 (initial inputBits) = run m 13116 (run m 16 (initial inputBits)) := trace_run_add m 16 13116 _
    _ = run m 13116 cfg1 := congrArg (run m 13116) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 13116
theorem trace_match : (final m 134 0 f).state = 0 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
