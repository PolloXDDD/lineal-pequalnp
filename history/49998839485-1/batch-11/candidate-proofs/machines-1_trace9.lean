import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩]⟩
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
def cfg1 : Config := ⟨2, ⟨[.zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .one], .one, [.zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .zero, .one, .zero, .zero, .blank, .zero, .one, .zero, .zero, .blank, .zero, .one, .zero, .zero, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨1, ⟨[.blank, .one, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .one], .zero, [.zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .one], .one, [.zero, .zero, .one, .zero, .zero, .blank, .zero, .one, .zero, .zero, .blank, .zero, .one, .zero, .zero, .one]⟩⟩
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
theorem full_prefix : run m 1056 (initial inputBits) = cfg2 := by
  calc
    run m 1056 (initial inputBits) = run m 1024 (run m 32 (initial inputBits)) := trace_run_add m 32 1024 _
    _ = run m 1024 cfg2 := congrArg (run m 1024) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 1024
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
