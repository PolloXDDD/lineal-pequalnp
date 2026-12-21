import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨7, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨7, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(3, false)], [], [(0, false), (4, true), (6, true)], [(6, true)], [(1, false)], [(5, false)], [], [], [(1, false)], [(5, false)], [(0, true), (5, true), (4, true)], [(0, false), (1, true)], [(1, true), (5, false)], [(5, true), (3, false)], [(6, true), (6, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 11 * (encode f).length + 17 = 1986 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨7, ⟨[.blank, .blank, .one, .zero, .zero, .one, .zero, .one], .zero, [.one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[.zero, .blank, .zero], .blank, [.zero, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨4, ⟨[.one, .zero, .zero, .one, .one, .one, .blank, .blank, .one, .zero, .zero, .one, .zero, .one], .one, [.zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .blank, .zero, .blank, .zero, .zero, .zero, .one]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨4, ⟨[.zero, .one, .zero, .blank, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .blank, .blank, .one, .zero, .zero, .one, .zero, .one], .one, [.zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .blank, .blank, .one, .blank, .blank, .zero, .blank, .zero, .zero, .zero, .one]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨1, ⟨[.blank, .blank, .zero, .one, .zero, .blank, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .blank, .blank, .one, .zero, .zero, .one, .zero, .one], .zero, [.zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero]⟩, ⟨[.zero], .one, [.one, .blank, .one, .blank, .blank, .zero, .blank, .zero, .zero, .zero, .one]⟩⟩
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
theorem full_prefix : run m 1986 (initial inputBits) = cfg4 := by
  calc
    run m 1986 (initial inputBits) = run m 1922 (run m 64 (initial inputBits)) := trace_run_add m 64 1922 _
    _ = run m 1922 cfg4 := congrArg (run m 1922) prefix4
    _ = cfg4 := trace_stable m cfg4 (by decide) 1922
theorem trace_match : (final m 11 17 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
