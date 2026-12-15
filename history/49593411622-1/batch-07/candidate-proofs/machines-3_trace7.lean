import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨7, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨7, .one, .blank, .left, .stay⟩,
  ⟨7, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨7, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨7, .zero, .blank, .stay, .left⟩,
  ⟨7, .zero, .one, .right, .stay⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨7, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨7, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩]⟩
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
def cfg1 : Config := ⟨7, ⟨[.one, .blank], .zero, [.zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .one, .zero]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨1, ⟨[.blank, .zero, .one, .blank], .one, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .one, .zero]⟩⟩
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
