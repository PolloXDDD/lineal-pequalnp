import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨7, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨7, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨7, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨7, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨7, .one, .zero, .left, .stay⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨7, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨7, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩]⟩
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
def cfg1 : Config := ⟨0, ⟨[.blank], .one, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .one, .one], .blank, []⟩⟩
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
