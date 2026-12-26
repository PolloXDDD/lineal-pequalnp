import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨7, .one, .blank, .left, .left⟩,
  ⟨7, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨7, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨7, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨7, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨7, .zero, .zero, .right, .right⟩,
  ⟨7, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨7, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩]⟩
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
def cfg1 : Config := ⟨4, ⟨[.zero, .zero, .zero, .zero, .blank, .one, .zero, .zero], .one, [.one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .zero], .one, [.blank]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨0, ⟨[.one, .blank, .zero, .zero, .zero, .blank, .one, .zero, .zero], .zero, [.blank, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank, .zero], .zero, []⟩⟩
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
