import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(0, false)], [(1, true), (2, false), (2, false)], [], [(4, false)], [], [(5, false), (2, true)], [], [(1, false), (0, true), (1, true)], [(4, true), (3, false), (2, false)], [(3, false), (3, false)], [(5, false)], [(3, false)], [(5, true), (0, false)], [], [(2, true), (2, false)], [(5, true), (3, true), (0, false)], [(5, false)], [(0, false), (4, false), (1, false)], [], [(1, true), (0, false), (2, false)], []]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 2040 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨4, ⟨[.zero, .one, .zero, .zero], .zero, [.blank, .blank, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .zero], .one, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨1, ⟨[.zero, .one, .zero, .zero], .one, [.blank, .blank, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank, .zero], .blank, []⟩⟩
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
theorem full_prefix : run m 2040 (initial inputBits) = cfg2 := by
  calc
    run m 2040 (initial inputBits) = run m 2008 (run m 32 (initial inputBits)) := trace_run_add m 32 2008 _
    _ = run m 2008 cfg2 := congrArg (run m 2008) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 2008
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
