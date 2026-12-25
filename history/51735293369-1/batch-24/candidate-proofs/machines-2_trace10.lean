import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨7, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨7, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨7, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨7, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨7, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨7, .one, .zero, .left, .right⟩,
  ⟨7, .one, .zero, .right, .right⟩,
  ⟨7, .one, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨7, .blank, .blank, .stay, .left⟩,
  ⟨7, .zero, .one, .right, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨7, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(0, false)], [(0, false)], [], [(1, true)], [(1, false), (2, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 312 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨7, ⟨[.zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero], .one, [.one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .zero]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨7, ⟨[.one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero], .one, [.zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .zero]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨7, ⟨[.one, .one, .zero, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero], .one, [.one]⟩, ⟨[.zero, .zero], .one, [.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .zero]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨1, ⟨[.one, .one, .zero, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero], .zero, [.one]⟩, ⟨[.zero, .zero], .one, [.blank, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .zero]⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 312 (initial inputBits) = cfg4 := by
  calc
    run m 312 (initial inputBits) = run m 248 (run m 64 (initial inputBits)) := trace_run_add m 64 248 _
    _ = run m 248 cfg4 := congrArg (run m 248) prefix4
    _ = cfg4 := trace_stable m cfg4 (by decide) 248
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
