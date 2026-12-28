import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨4, [
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩]⟩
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
def cfg1 : Config := ⟨2, ⟨[.zero, .one, .one, .zero, .one], .one, [.one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨4, ⟨[.one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .one, []⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨2, ⟨[.one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨2, ⟨[.zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨2, ⟨[.zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨2, ⟨[.one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨2, ⟨[.zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨2, ⟨[.one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨2, ⟨[.zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨2, ⟨[.zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨2, ⟨[.zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨2, ⟨[.one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def cfg13 : Config := ⟨2, ⟨[.one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment13 : run m 16 cfg12 = cfg13 := by rfl
theorem prefix13 : run m 208 (initial inputBits) = cfg13 := by
  calc
    run m 208 (initial inputBits) = run m 16 (run m 192 (initial inputBits)) := trace_run_add m 192 16 _
    _ = run m 16 cfg12 := congrArg (run m 16) prefix12
    _ = cfg13 := segment13
def cfg14 : Config := ⟨2, ⟨[.one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment14 : run m 16 cfg13 = cfg14 := by rfl
theorem prefix14 : run m 224 (initial inputBits) = cfg14 := by
  calc
    run m 224 (initial inputBits) = run m 16 (run m 208 (initial inputBits)) := trace_run_add m 208 16 _
    _ = run m 16 cfg13 := congrArg (run m 16) prefix13
    _ = cfg14 := segment14
def cfg15 : Config := ⟨2, ⟨[.zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment15 : run m 16 cfg14 = cfg15 := by rfl
theorem prefix15 : run m 240 (initial inputBits) = cfg15 := by
  calc
    run m 240 (initial inputBits) = run m 16 (run m 224 (initial inputBits)) := trace_run_add m 224 16 _
    _ = run m 16 cfg14 := congrArg (run m 16) prefix14
    _ = cfg15 := segment15
def cfg16 : Config := ⟨5, ⟨[.one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment16 : run m 16 cfg15 = cfg16 := by rfl
theorem prefix16 : run m 256 (initial inputBits) = cfg16 := by
  calc
    run m 256 (initial inputBits) = run m 16 (run m 240 (initial inputBits)) := trace_run_add m 240 16 _
    _ = run m 16 cfg15 := congrArg (run m 16) prefix15
    _ = cfg16 := segment16
def cfg17 : Config := ⟨5, ⟨[.zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .zero, []⟩⟩
theorem segment17 : run m 16 cfg16 = cfg17 := by rfl
theorem prefix17 : run m 272 (initial inputBits) = cfg17 := by
  calc
    run m 272 (initial inputBits) = run m 16 (run m 256 (initial inputBits)) := trace_run_add m 256 16 _
    _ = run m 16 cfg16 := congrArg (run m 16) prefix16
    _ = cfg17 := segment17
def cfg18 : Config := ⟨2, ⟨[.one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment18 : run m 16 cfg17 = cfg18 := by rfl
theorem prefix18 : run m 288 (initial inputBits) = cfg18 := by
  calc
    run m 288 (initial inputBits) = run m 16 (run m 272 (initial inputBits)) := trace_run_add m 272 16 _
    _ = run m 16 cfg17 := congrArg (run m 16) prefix17
    _ = cfg18 := segment18
def cfg19 : Config := ⟨5, ⟨[.one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .zero, []⟩⟩
theorem segment19 : run m 16 cfg18 = cfg19 := by rfl
theorem prefix19 : run m 304 (initial inputBits) = cfg19 := by
  calc
    run m 304 (initial inputBits) = run m 16 (run m 288 (initial inputBits)) := trace_run_add m 288 16 _
    _ = run m 16 cfg18 := congrArg (run m 16) prefix18
    _ = cfg19 := segment19
def cfg20 : Config := ⟨5, ⟨[.one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .zero, []⟩⟩
theorem segment20 : run m 16 cfg19 = cfg20 := by rfl
theorem prefix20 : run m 320 (initial inputBits) = cfg20 := by
  calc
    run m 320 (initial inputBits) = run m 16 (run m 304 (initial inputBits)) := trace_run_add m 304 16 _
    _ = run m 16 cfg19 := congrArg (run m 16) prefix19
    _ = cfg20 := segment20
def cfg21 : Config := ⟨2, ⟨[.one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .zero, []⟩, ⟨[.zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .blank, []⟩⟩
theorem segment21 : run m 16 cfg20 = cfg21 := by rfl
theorem prefix21 : run m 336 (initial inputBits) = cfg21 := by
  calc
    run m 336 (initial inputBits) = run m 16 (run m 320 (initial inputBits)) := trace_run_add m 320 16 _
    _ = run m 16 cfg20 := congrArg (run m 16) prefix20
    _ = cfg21 := segment21
def cfg22 : Config := ⟨1, ⟨[.zero, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .one, .zero, .one], .one, [.zero]⟩, ⟨[.zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .one, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero, .zero, .one, .zero, .zero, .zero], .one, []⟩⟩
theorem segment22 : run m 16 cfg21 = cfg22 := by rfl
theorem prefix22 : run m 352 (initial inputBits) = cfg22 := by
  calc
    run m 352 (initial inputBits) = run m 16 (run m 336 (initial inputBits)) := trace_run_add m 336 16 _
    _ = run m 16 cfg21 := congrArg (run m 16) prefix21
    _ = cfg22 := segment22
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 880 (initial inputBits) = cfg22 := by
  calc
    run m 880 (initial inputBits) = run m 528 (run m 352 (initial inputBits)) := trace_run_add m 352 528 _
    _ = run m 528 cfg22 := congrArg (run m 528) prefix22
    _ = cfg22 := trace_stable m cfg22 (by decide) 528
theorem trace_match : (final m 8 8 f).state = 1 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
