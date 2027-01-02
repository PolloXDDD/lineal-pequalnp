import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(1, true), (1, true), (1, false)]]
def inputBits : List Sym := [.one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 8 * (encode f).length + 8 = 152 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨2, ⟨[.zero], .zero, [.one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .one, .one, .one, .blank], .blank, [.one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨0, ⟨[], .blank, [.one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank, .blank, .one, .one, .one, .blank], .one, [.blank]⟩⟩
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
theorem full_prefix : run m 152 (initial inputBits) = cfg2 := by
  calc
    run m 152 (initial inputBits) = run m 120 (run m 32 (initial inputBits)) := trace_run_add m 32 120 _
    _ = run m 120 cfg2 := congrArg (run m 120) prefix2
    _ = cfg2 := trace_stable m cfg2 (by decide) 120
theorem trace_match : (final m 8 8 f).state = 0 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
