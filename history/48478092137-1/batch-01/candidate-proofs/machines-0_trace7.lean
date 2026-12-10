import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(0, false), (4, false)], [(4, false), (0, true)], [(2, true)], [(2, false), (0, true), (4, false)], [(4, true), (0, false), (0, true)], [(3, false), (3, false)], [(2, true), (0, true), (3, true)], [(0, false)], [], [(1, false), (1, false)], [(1, false), (4, false), (4, false)], [], [(4, false), (4, false), (4, true)], [(4, false), (3, true)], [(0, true), (4, false), (2, false)], [(3, true), (2, true)], [(2, true), (4, true)], [(1, true), (3, false), (3, false)], [], [(0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 2448 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨1, ⟨[], .blank, [.one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero]⟩⟩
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
theorem full_prefix : run m 2448 (initial inputBits) = cfg1 := by
  calc
    run m 2448 (initial inputBits) = run m 2432 (run m 16 (initial inputBits)) := trace_run_add m 16 2432 _
    _ = run m 2432 cfg1 := congrArg (run m 2432) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 2432
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
