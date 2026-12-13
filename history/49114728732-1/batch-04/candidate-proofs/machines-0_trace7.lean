import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨6, [
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨7, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨7, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨7, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨7, .one, .one, .right, .right⟩,
  ⟨7, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨7, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(0, false), (4, false)], [(4, false), (0, true)], [(2, true)], [(2, false), (0, true), (4, false)], [(4, true), (0, false), (0, true)], [(3, false), (3, false)], [(2, true), (0, true), (3, true)], [(0, false)], [], [(1, false), (1, false)], [(1, false), (4, false), (4, false)], [], [(4, false), (4, false), (4, true)], [(4, false), (3, true)], [(0, true), (4, false), (2, false)], [(3, true), (2, true)], [(2, true), (4, true)], [(1, true), (3, false), (3, false)], [], [(0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 6 * (encode f).length + 24 = 1854 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨4, ⟨[.zero, .blank, .one, .zero, .blank, .one], .zero, [.one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank], .zero, [.one, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨6, ⟨[.zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .one, [.one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank, .blank, .zero], .zero, [.blank]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨4, ⟨[.one, .one, .zero, .blank, .zero, .zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .zero, [.one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.blank], .zero, [.blank, .zero, .zero, .blank]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨7, ⟨[.blank, .one, .one, .one, .one, .zero, .blank, .blank, .one, .one, .one, .zero, .blank, .zero, .zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .one, [.one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .zero, [.zero, .zero, .blank, .blank, .blank]⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨2, ⟨[.zero, .blank, .one, .one, .zero, .blank, .one, .one, .one, .one, .zero, .blank, .blank, .one, .one, .one, .zero, .blank, .zero, .zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .one, [.one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .blank, [.one, .blank, .blank, .zero, .blank, .blank, .blank]⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨4, ⟨[.zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .blank, .one, .one, .zero, .blank, .one, .one, .one, .one, .zero, .blank, .blank, .one, .one, .one, .zero, .blank, .zero, .zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .one, [.one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.one, .blank, .blank, .blank, .blank, .blank, .zero, .one, .blank, .blank, .zero, .blank, .blank, .blank]⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨6, ⟨[.blank, .one, .zero, .zero, .one, .zero, .blank, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .blank, .one, .one, .zero, .blank, .one, .one, .one, .one, .zero, .blank, .blank, .one, .one, .one, .zero, .blank, .zero, .zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .blank, [.zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .blank, .zero], .zero, [.zero, .blank, .blank, .blank, .blank, .blank, .zero, .one, .blank, .blank, .zero, .blank, .blank, .blank]⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨1, ⟨[.blank, .zero, .zero, .blank, .zero, .zero, .blank, .one, .blank, .one, .zero, .zero, .one, .zero, .blank, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .blank, .one, .one, .zero, .blank, .one, .one, .one, .one, .zero, .blank, .blank, .one, .one, .one, .zero, .blank, .zero, .zero, .zero, .zero, .one, .blank, .one, .zero, .blank, .one, .zero, .blank, .one], .zero, [.one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .blank, .zero], .one, [.one, .one, .blank, .blank, .blank, .blank, .blank, .zero, .one, .blank, .blank, .zero, .blank, .blank, .blank]⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 1854 (initial inputBits) = cfg8 := by
  calc
    run m 1854 (initial inputBits) = run m 1726 (run m 128 (initial inputBits)) := trace_run_add m 128 1726 _
    _ = run m 1726 cfg8 := congrArg (run m 1726) prefix8
    _ = cfg8 := trace_stable m cfg8 (by decide) 1726
theorem trace_match : (final m 6 24 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
