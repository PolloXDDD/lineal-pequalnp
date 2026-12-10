import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨7, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨7, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨7, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨7, .zero, .zero, .left, .left⟩,
  ⟨7, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨7, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨7, .zero, .blank, .right, .stay⟩]⟩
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
def cfg1 : Config := ⟨1, ⟨[.blank], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .one]⟩⟩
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
theorem full_prefix : run m 2056 (initial inputBits) = cfg1 := by
  calc
    run m 2056 (initial inputBits) = run m 2040 (run m 16 (initial inputBits)) := trace_run_add m 16 2040 _
    _ = run m 2040 cfg1 := congrArg (run m 2040) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 2040
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
