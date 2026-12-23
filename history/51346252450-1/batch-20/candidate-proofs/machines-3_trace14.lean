import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨7, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨7, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨7, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨7, .zero, .one, .stay, .right⟩]⟩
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
def cfg1 : Config := ⟨0, ⟨[.blank], .one, [.zero, .one, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .blank], .one, [.zero]⟩⟩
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
theorem full_prefix : run m 792 (initial inputBits) = cfg1 := by
  calc
    run m 792 (initial inputBits) = run m 776 (run m 16 (initial inputBits)) := trace_run_add m 16 776 _
    _ = run m 776 cfg1 := congrArg (run m 776) prefix1
    _ = cfg1 := trace_stable m cfg1 (by decide) 776
theorem trace_match : (final m 8 8 f).state = 0 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
