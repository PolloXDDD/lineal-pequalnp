import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨7, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨7, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨7, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨7, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨7, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩]⟩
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
def cfg1 : Config := ⟨1, ⟨[.blank], .blank, [.one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .zero, .one, .zero, .blank], .blank, []⟩⟩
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
