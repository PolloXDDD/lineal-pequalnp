import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨7, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨7, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨7, .zero, .zero, .stay, .right⟩,
  ⟨7, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨7, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨7, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨7, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨7, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(1, true), (4, false)], [(3, true), (3, true), (0, false)], [(1, false), (1, true)], [(4, true), (4, true)], [(0, true), (1, true)], [], [(4, true), (2, false), (2, true)], [(0, false), (4, false)], [], [], []]
def inputBits : List Sym := [.one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 1056 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨1, ⟨[], .blank, [.one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .blank, []⟩⟩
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
theorem full_prefix : run m 1056 (initial inputBits) = cfg1 := by
  calc
    run m 1056 (initial inputBits) = run m 1040 (run m 16 (initial inputBits)) := trace_run_add m 16 1040 _
    _ = run m 1040 cfg1 := congrArg (run m 1040) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 1040
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
