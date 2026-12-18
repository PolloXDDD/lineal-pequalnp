import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩]⟩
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
def cfg1 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .zero, [.zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .zero, [.one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .one, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .one, [.one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨2, ⟨[.one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one, .one], .blank, []⟩, ⟨[.zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .one], .blank, []⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def Drift (s : Config) : Prop := s.state = 2 ∧ s.a.head = .blank ∧ s.b.head = .blank ∧ s.a.right = [] ∧ s.b.right = []
theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by
  unfold Drift at hs
  rcases hs with ⟨hq, ha, hb, haempty, hbempty⟩
  simp [Drift, step, m, Sym.idx, Tape.move, hq, ha, hb, haempty, hbempty]
theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
theorem suffix_state : (run m 688 cfg12).state = 2 := by
  have h : Drift cfg12 := by
    unfold Drift
    decide
  have hh := drift_run 688 cfg12 h
  unfold Drift at hh
  exact hh.1
theorem trace_match : (final m 8 8 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m 880 (initial inputBits) = run m 688 cfg12 :=
    (trace_run_add m 192 688 _).trans (congrArg (run m 688) prefix12)
  rw [h, suffix_state] <;> decide
#print axioms encoding_match
#print axioms trace_match
