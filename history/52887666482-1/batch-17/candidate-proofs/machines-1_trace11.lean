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
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[], [(0, true)], [], [(1, false), (1, true)], [(1, true), (0, false), (0, false)], [(1, false), (1, true), (0, true)], [(1, true)], [(0, true)], [(0, true)], [], [(1, true), (1, false), (1, false)], [(1, true)], [(0, true), (1, false), (1, true)], [], [], [(1, true), (0, true), (1, true)], [(0, true), (0, true), (1, false)], [(1, false)], [], [(0, false), (1, true), (0, true)], [(1, false), (0, true), (1, true)], [(0, true), (1, false), (0, false)], [(0, false), (1, false)], [], [(0, true), (1, true), (1, false)]]
def inputBits : List Sym := [.one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 14 * (encode f).length + 19 = 3533 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨3, ⟨[.one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .zero, .one], .one, [.blank]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨5, ⟨[.one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .zero, .blank], .one, [.one, .blank]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨4, ⟨[.zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .one, .zero, .blank], .blank, [.blank]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨4, ⟨[.one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .blank], .blank, []⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨2, ⟨[.one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .blank, [.one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .blank], .zero, [.one, .one, .blank]⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨3, ⟨[.zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .zero, [.one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .blank], .blank, [.blank]⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨5, ⟨[.one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank, .zero, .zero, .blank], .blank, [.blank]⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨4, ⟨[.one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .one, .zero, .blank], .blank, [.blank, .blank]⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨5, ⟨[.one, .zero, .zero, .one, .one, .blank, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .one, [.blank, .blank, .blank, .blank]⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨4, ⟨[.zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .blank, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .zero, [.one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one], .zero, [.one, .blank, .blank, .blank, .blank]⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨4, ⟨[.zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .blank, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .one, .one, .one, .one], .blank, []⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨4, ⟨[.zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .blank, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .one, [.one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.zero, .one, .zero, .zero, .one, .one, .one, .one], .blank, []⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def cfg13 : Config := ⟨1, ⟨[.one, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .blank, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .blank, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .zero, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero], .blank, [.zero, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .zero, .zero, .one, .one, .one, .one], .zero, [.blank]⟩⟩
theorem segment13 : run m 16 cfg12 = cfg13 := by rfl
theorem prefix13 : run m 208 (initial inputBits) = cfg13 := by
  calc
    run m 208 (initial inputBits) = run m 16 (run m 192 (initial inputBits)) := trace_run_add m 192 16 _
    _ = run m 16 cfg12 := congrArg (run m 16) prefix12
    _ = cfg13 := segment13
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 3533 (initial inputBits) = cfg13 := by
  calc
    run m 3533 (initial inputBits) = run m 3325 (run m 208 (initial inputBits)) := trace_run_add m 208 3325 _
    _ = run m 3325 cfg13 := congrArg (run m 3325) prefix13
    _ = cfg13 := trace_stable m cfg13 (by decide) 3325
theorem trace_match : (final m 14 19 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
