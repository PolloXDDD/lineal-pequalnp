import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(0, false)], [(0, false)], [(1, false), (0, false)], [], [(0, false), (1, true), (0, true)], [(1, true), (1, false), (0, true)], [(0, false)], [(1, false), (0, true)], [(0, true), (1, true), (0, true)], [], [], [(1, true), (0, true)], [(0, true), (1, false)], [(1, true)], [], [(0, true), (0, false)], [(0, false), (0, true)], [(0, true), (1, false), (1, true)], [(0, true), (0, true)], [(0, true), (0, false)], [], [(1, false), (0, false)], [(1, false), (0, false)], [(0, false), (0, false)], [(1, true), (1, true), (1, true)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 2056 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨2, ⟨[.zero, .one, .zero, .one, .one, .zero, .blank], .blank, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨1, ⟨[.blank, .zero, .one, .zero, .one, .one, .zero, .blank], .one, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .blank, .one, .one]⟩⟩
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
theorem full_prefix : run m 2056 (initial inputBits) = cfg2 := by
  calc
    run m 2056 (initial inputBits) = run m 2024 (run m 32 (initial inputBits)) := trace_run_add m 32 2024 _
    _ = run m 2024 cfg2 := congrArg (run m 2024) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 2024
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
