import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨7, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨7, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨7, .blank, .blank, .stay, .left⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨7, .blank, .blank, .left, .stay⟩,
  ⟨7, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨7, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨7, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨7, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(0, false), (1, false), (0, false)], [(3, true)], [(1, false)], [(2, false)], [(0, true)], [(3, false), (3, false), (3, true)], [(3, true), (2, false)], [(0, false), (3, false), (2, false)], [(2, false), (1, false)], [(0, false), (0, true)], [(2, false)], [], [], [(2, true), (0, false), (0, true)], [(0, true), (2, false), (3, false)], [], [(2, false), (0, false)], [], [], [], [(3, false)], [(0, false), (2, false), (1, true)], [(2, false), (2, true)], [(0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 16 * (encode f).length + 32 = 4224 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨5, ⟨[.one, .blank, .blank, .blank, .zero, .one], .one, [.zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .zero, .zero], .zero, [.zero]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨5, ⟨[.blank, .one, .blank, .blank, .blank, .zero, .one], .one, [.one, .blank, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .blank, .zero, .zero], .blank, [.one]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨1, ⟨[.blank, .one, .blank, .blank, .blank, .zero, .one], .blank, [.one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .zero, .zero, .zero], .zero, [.blank]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 4224 (initial inputBits) = cfg3 := by
  calc
    run m 4224 (initial inputBits) = run m 4176 (run m 48 (initial inputBits)) := trace_run_add m 48 4176 _
    _ = run m 4176 cfg3 := congrArg (run m 4176) prefix3
    _ = cfg3 := trace_stable m cfg3 (by decide) 4176
theorem trace_match : (final m 16 32 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
