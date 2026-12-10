import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨6, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨7, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨7, .one, .one, .right, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨7, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨7, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨7, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨7, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨7, .blank, .zero, .left, .right⟩,
  ⟨7, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨7, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(1, true)], [(1, true)], [(2, true), (0, false), (0, true)], [(2, false), (1, false)], [(1, false), (1, false)]]
def inputBits : List Sym := [.one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 488 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨2, ⟨[.one, .one, .zero, .one, .one], .zero, [.zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero], .blank, [.blank, .one, .blank, .one, .blank, .blank, .blank, .one, .blank]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨5, ⟨[.one, .one], .one, [.blank, .blank, .blank, .zero, .zero, .blank, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero], .blank, [.one, .one, .blank, .one, .blank, .blank, .blank, .one, .blank]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨1, ⟨[.one, .one, .one], .zero, [.blank, .blank, .zero, .zero, .blank, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .one, .one, .zero], .zero, [.one, .blank, .blank, .blank, .one, .blank]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 488 (initial inputBits) = cfg3 := by
  calc
    run m 488 (initial inputBits) = run m 440 (run m 48 (initial inputBits)) := trace_run_add m 48 440 _
    _ = run m 440 cfg3 := congrArg (run m 440) prefix3
    _ = cfg3 := trace_stable m cfg3 (by decide) 440
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
