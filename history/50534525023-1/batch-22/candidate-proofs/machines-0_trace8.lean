import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨4, [
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(3, false)], [], [(0, false), (4, true), (6, true)], [(6, true)], [(1, false)], [(5, false)], [], [], [(1, false)], [(5, false)], [(0, true), (5, true), (4, true)], [(0, false), (1, true)], [(1, true), (5, false)], [(5, true), (3, false)], [(6, true), (6, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 1440 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨1, ⟨[.one, .zero, .zero, .blank, .blank], .one, [.one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[.one], .zero, [.blank]⟩⟩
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
theorem full_prefix : run m 1440 (initial inputBits) = cfg1 := by
  calc
    run m 1440 (initial inputBits) = run m 1424 (run m 16 (initial inputBits)) := trace_run_add m 16 1424 _
    _ = run m 1424 cfg1 := congrArg (run m 1424) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 1424
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
