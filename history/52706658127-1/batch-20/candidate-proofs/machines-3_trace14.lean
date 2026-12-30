import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨7, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨7, .blank, .one, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨7, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨7, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨7, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩]⟩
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
def cfg1 : Config := ⟨4, ⟨[], .blank, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .zero, .zero, .blank, .blank, .zero], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨1, ⟨[], .zero, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .blank, .blank, .zero], .one, [.one]⟩⟩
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
theorem full_prefix : run m 880 (initial inputBits) = cfg2 := by
  calc
    run m 880 (initial inputBits) = run m 848 (run m 32 (initial inputBits)) := trace_run_add m 32 848 _
    _ = run m 848 cfg2 := congrArg (run m 848) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 848
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
