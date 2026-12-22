import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨7, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨7, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨7, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩]⟩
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
def cfg1 : Config := ⟨1, ⟨[], .blank, [.blank, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .blank], .blank, []⟩⟩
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
