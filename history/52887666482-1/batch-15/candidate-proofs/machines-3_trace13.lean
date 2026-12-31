import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨7, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨7, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨7, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨7, .zero, .one, .right, .left⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(2, true)], [(1, false), (1, true)], [(2, true), (1, true), (2, true)], [(1, false), (2, false)], [], [], [], [(2, false), (2, false)], [(0, false)], [(0, true)], [(2, true), (1, true), (1, false)], [(2, false), (1, true), (1, false)], [], [(1, true), (2, true), (2, true)], [(0, true)], [(1, true), (0, true), (1, true)], [(0, true), (1, true)], [(0, false), (0, true), (1, false)], [(2, false), (2, false)], [(1, false), (1, true), (0, true)], [(2, false)], [(0, true), (0, false)], [(1, true)], []]
def inputBits : List Sym := [.one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 2168 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨1, ⟨[.blank, .blank, .blank, .blank, .blank], .zero, [.zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank, .one, .one, .one, .one, .one], .blank, []⟩⟩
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
theorem full_prefix : run m 2168 (initial inputBits) = cfg1 := by
  calc
    run m 2168 (initial inputBits) = run m 2152 (run m 16 (initial inputBits)) := trace_run_add m 16 2152 _
    _ = run m 2152 cfg1 := congrArg (run m 2152) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 2152
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
