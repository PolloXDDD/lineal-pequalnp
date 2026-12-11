import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨7, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨7, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨7, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨7, .one, .zero, .stay, .left⟩,
  ⟨7, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨7, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩]⟩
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
def cfg1 : Config := ⟨2, ⟨[.blank, .one, .blank], .zero, [.zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[.blank, .zero, .one, .blank, .blank], .zero, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨1, ⟨[.zero, .one, .one, .zero, .zero, .zero, .one, .blank], .one, [.one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .zero, .blank, .blank, .one, .zero]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 1440 (initial inputBits) = cfg2 := by
  calc
    run m 1440 (initial inputBits) = run m 1408 (run m 32 (initial inputBits)) := trace_run_add m 32 1408 _
    _ = run m 1408 cfg2 := congrArg (run m 1408) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 1408
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
