import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨7, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨7, .blank, .one, .left, .right⟩,
  ⟨7, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨7, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(3, false), (0, false), (5, false)], [(2, false), (2, false)], [(2, true)], [(1, false), (2, false)], [], [(1, false), (2, true), (5, true)], [(1, true), (5, true), (0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 880 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨6, ⟨[.blank, .blank, .blank, .blank, .zero, .one, .blank, .zero, .zero, .zero], .blank, [.zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .zero, .zero, .blank, .zero]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨5, ⟨[.blank, .one, .blank, .zero, .one, .blank, .blank, .blank, .blank, .blank, .zero, .one, .blank, .zero, .zero, .zero], .blank, [.zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .blank], .blank, [.zero, .zero, .zero, .blank, .zero, .zero, .blank, .zero]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨1, ⟨[.blank, .zero, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .blank, .one, .blank, .zero, .one, .blank, .blank, .blank, .blank, .blank, .zero, .one, .blank, .zero, .zero, .zero], .blank, [.one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .one], .zero, [.zero, .zero, .zero, .zero, .zero, .blank, .zero, .zero, .blank, .zero]⟩⟩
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
theorem full_prefix : run m 880 (initial inputBits) = cfg3 := by
  calc
    run m 880 (initial inputBits) = run m 832 (run m 48 (initial inputBits)) := trace_run_add m 48 832 _
    _ = run m 832 cfg3 := congrArg (run m 832) prefix3
    _ = cfg3 := trace_stable m cfg3 (by decide) 832
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
