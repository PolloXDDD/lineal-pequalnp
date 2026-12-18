import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(1, true)], [(2, false)], [(2, false), (2, false), (0, true)], [(0, false), (0, true), (2, true)], [(0, false), (1, false)], [(2, false), (0, false)], [], [(1, false), (1, false), (0, true)], [], [(2, true), (1, false)], [(2, true)], [(1, false), (2, true)], [], [(0, false), (2, false)], [(0, false), (2, false), (2, false)], [(0, false), (2, false)], [(0, true), (2, false)], [], [(2, true), (0, false)], [], [(2, true), (0, true)], [(2, true), (2, false)], [(1, true)], [(1, true)], [(2, true)]]
def inputBits : List Sym := [.one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 9 * (encode f).length + 24 = 2517 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨1, ⟨[.one, .zero, .blank, .one, .zero], .one, [.blank, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .blank, .blank, .zero, .zero], .blank, []⟩⟩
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
theorem full_prefix : run m 2517 (initial inputBits) = cfg1 := by
  calc
    run m 2517 (initial inputBits) = run m 2501 (run m 16 (initial inputBits)) := trace_run_add m 16 2501 _
    _ = run m 2501 cfg1 := congrArg (run m 2501) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 2501
theorem trace_match : (final m 9 24 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
