import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(1, true), (2, true), (6, true)], [(5, true)], [(1, false)], [(5, true), (5, true), (5, false)], [(1, false), (3, false)], [(4, false)]]
def inputBits : List Sym := [.one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 776 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨3, ⟨[.zero], .zero, [.blank, .blank, .blank, .blank, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .zero, [.blank, .blank, .zero, .blank, .zero, .blank, .zero]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨0, ⟨[], .zero, [.blank, .blank, .blank, .blank, .blank, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .one, [.blank, .zero, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .zero]⟩⟩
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
theorem full_prefix : run m 776 (initial inputBits) = cfg2 := by
  calc
    run m 776 (initial inputBits) = run m 744 (run m 32 (initial inputBits)) := trace_run_add m 32 744 _
    _ = run m 744 cfg2 := congrArg (run m 744) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 744
theorem trace_match : (final m 8 8 f).state = 0 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
