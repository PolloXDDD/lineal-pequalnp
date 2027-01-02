import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨7, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨7, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨7, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[], [(0, true)], [], [(1, false), (1, true)], [(1, true), (0, false), (0, false)], [(1, false), (1, true), (0, true)], [(1, true)], [(0, true)], [(0, true)], [], [(1, true), (1, false), (1, false)], [(1, true)], [(0, true), (1, false), (1, true)], [], [], [(1, true), (0, true), (1, true)], [(0, true), (0, true), (1, false)], [(1, false)], [], [(0, false), (1, true), (0, true)], [(1, false), (0, true), (1, true)], [(0, true), (1, false), (0, false)], [(0, false), (1, false)], [], [(0, true), (1, true), (1, false)]]
def inputBits : List Sym := [.one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 2016 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨1, ⟨[], .blank, [.blank, .zero, .zero, .zero, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank, .zero, .zero], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 2016 (initial inputBits) = cfg1 := by
  calc
    run m 2016 (initial inputBits) = run m 2000 (run m 16 (initial inputBits)) := trace_run_add m 16 2000 _
    _ = run m 2000 cfg1 := congrArg (run m 2000) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 2000
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
