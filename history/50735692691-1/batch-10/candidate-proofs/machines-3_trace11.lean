import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨7, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨7, .zero, .zero, .left, .right⟩,
  ⟨7, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨7, .blank, .blank, .stay, .stay⟩,
  ⟨7, .one, .blank, .right, .right⟩,
  ⟨7, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨7, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨7, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨7, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩]⟩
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
def cfg1 : Config := ⟨1, ⟨[], .blank, [.one, .zero, .blank, .blank, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .blank, [.zero, .blank]⟩⟩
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
theorem full_prefix : run m 880 (initial inputBits) = cfg1 := by
  calc
    run m 880 (initial inputBits) = run m 864 (run m 16 (initial inputBits)) := trace_run_add m 16 864 _
    _ = run m 864 cfg1 := congrArg (run m 864) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 864
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
