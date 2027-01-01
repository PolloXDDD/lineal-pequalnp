import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨7, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨7, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨7, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨7, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨7, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨7, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨7, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨7, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(0, false)], [(0, false), (0, true)], [(0, true), (2, false)], [(3, false)], [(3, false), (0, true), (1, false)], [(2, true), (1, true), (1, true)], [(0, false), (0, false), (0, true)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 792 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨2, ⟨[.one], .blank, [.one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .zero, [.one, .zero, .blank]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨0, ⟨[.one], .zero, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .blank, [.blank, .zero, .blank]⟩⟩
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
theorem full_prefix : run m 792 (initial inputBits) = cfg2 := by
  calc
    run m 792 (initial inputBits) = run m 760 (run m 32 (initial inputBits)) := trace_run_add m 32 760 _
    _ = run m 760 cfg2 := congrArg (run m 760) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 760
theorem trace_match : (final m 8 8 f).state = 0 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
