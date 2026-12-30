import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(3, false), (0, false), (5, false)], [(2, false), (2, false)], [(2, true)], [(1, false), (2, false)], [], [(1, false), (2, true), (5, true)], [(1, true), (5, true), (0, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 13 * (encode f).length + 18 = 1435 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨2, ⟨[.zero, .one, .zero], .one, [.one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero], .blank, [.one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def cfg13 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment13 : run m 16 cfg12 = cfg13 := by rfl
theorem prefix13 : run m 208 (initial inputBits) = cfg13 := by
  calc
    run m 208 (initial inputBits) = run m 16 (run m 192 (initial inputBits)) := trace_run_add m 192 16 _
    _ = run m 16 cfg12 := congrArg (run m 16) prefix12
    _ = cfg13 := segment13
def cfg14 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment14 : run m 16 cfg13 = cfg14 := by rfl
theorem prefix14 : run m 224 (initial inputBits) = cfg14 := by
  calc
    run m 224 (initial inputBits) = run m 16 (run m 208 (initial inputBits)) := trace_run_add m 208 16 _
    _ = run m 16 cfg13 := congrArg (run m 16) prefix13
    _ = cfg14 := segment14
def cfg15 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment15 : run m 16 cfg14 = cfg15 := by rfl
theorem prefix15 : run m 240 (initial inputBits) = cfg15 := by
  calc
    run m 240 (initial inputBits) = run m 16 (run m 224 (initial inputBits)) := trace_run_add m 224 16 _
    _ = run m 16 cfg14 := congrArg (run m 16) prefix14
    _ = cfg15 := segment15
def cfg16 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment16 : run m 16 cfg15 = cfg16 := by rfl
theorem prefix16 : run m 256 (initial inputBits) = cfg16 := by
  calc
    run m 256 (initial inputBits) = run m 16 (run m 240 (initial inputBits)) := trace_run_add m 240 16 _
    _ = run m 16 cfg15 := congrArg (run m 16) prefix15
    _ = cfg16 := segment16
def cfg17 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment17 : run m 16 cfg16 = cfg17 := by rfl
theorem prefix17 : run m 272 (initial inputBits) = cfg17 := by
  calc
    run m 272 (initial inputBits) = run m 16 (run m 256 (initial inputBits)) := trace_run_add m 256 16 _
    _ = run m 16 cfg16 := congrArg (run m 16) prefix16
    _ = cfg17 := segment17
def cfg18 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment18 : run m 16 cfg17 = cfg18 := by rfl
theorem prefix18 : run m 288 (initial inputBits) = cfg18 := by
  calc
    run m 288 (initial inputBits) = run m 16 (run m 272 (initial inputBits)) := trace_run_add m 272 16 _
    _ = run m 16 cfg17 := congrArg (run m 16) prefix17
    _ = cfg18 := segment18
def cfg19 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment19 : run m 16 cfg18 = cfg19 := by rfl
theorem prefix19 : run m 304 (initial inputBits) = cfg19 := by
  calc
    run m 304 (initial inputBits) = run m 16 (run m 288 (initial inputBits)) := trace_run_add m 288 16 _
    _ = run m 16 cfg18 := congrArg (run m 16) prefix18
    _ = cfg19 := segment19
def cfg20 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment20 : run m 16 cfg19 = cfg20 := by rfl
theorem prefix20 : run m 320 (initial inputBits) = cfg20 := by
  calc
    run m 320 (initial inputBits) = run m 16 (run m 304 (initial inputBits)) := trace_run_add m 304 16 _
    _ = run m 16 cfg19 := congrArg (run m 16) prefix19
    _ = cfg20 := segment20
def cfg21 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment21 : run m 16 cfg20 = cfg21 := by rfl
theorem prefix21 : run m 336 (initial inputBits) = cfg21 := by
  calc
    run m 336 (initial inputBits) = run m 16 (run m 320 (initial inputBits)) := trace_run_add m 320 16 _
    _ = run m 16 cfg20 := congrArg (run m 16) prefix20
    _ = cfg21 := segment21
def cfg22 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment22 : run m 16 cfg21 = cfg22 := by rfl
theorem prefix22 : run m 352 (initial inputBits) = cfg22 := by
  calc
    run m 352 (initial inputBits) = run m 16 (run m 336 (initial inputBits)) := trace_run_add m 336 16 _
    _ = run m 16 cfg21 := congrArg (run m 16) prefix21
    _ = cfg22 := segment22
def cfg23 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment23 : run m 16 cfg22 = cfg23 := by rfl
theorem prefix23 : run m 368 (initial inputBits) = cfg23 := by
  calc
    run m 368 (initial inputBits) = run m 16 (run m 352 (initial inputBits)) := trace_run_add m 352 16 _
    _ = run m 16 cfg22 := congrArg (run m 16) prefix22
    _ = cfg23 := segment23
def cfg24 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment24 : run m 16 cfg23 = cfg24 := by rfl
theorem prefix24 : run m 384 (initial inputBits) = cfg24 := by
  calc
    run m 384 (initial inputBits) = run m 16 (run m 368 (initial inputBits)) := trace_run_add m 368 16 _
    _ = run m 16 cfg23 := congrArg (run m 16) prefix23
    _ = cfg24 := segment24
def cfg25 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment25 : run m 16 cfg24 = cfg25 := by rfl
theorem prefix25 : run m 400 (initial inputBits) = cfg25 := by
  calc
    run m 400 (initial inputBits) = run m 16 (run m 384 (initial inputBits)) := trace_run_add m 384 16 _
    _ = run m 16 cfg24 := congrArg (run m 16) prefix24
    _ = cfg25 := segment25
def cfg26 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment26 : run m 16 cfg25 = cfg26 := by rfl
theorem prefix26 : run m 416 (initial inputBits) = cfg26 := by
  calc
    run m 416 (initial inputBits) = run m 16 (run m 400 (initial inputBits)) := trace_run_add m 400 16 _
    _ = run m 16 cfg25 := congrArg (run m 16) prefix25
    _ = cfg26 := segment26
def cfg27 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment27 : run m 16 cfg26 = cfg27 := by rfl
theorem prefix27 : run m 432 (initial inputBits) = cfg27 := by
  calc
    run m 432 (initial inputBits) = run m 16 (run m 416 (initial inputBits)) := trace_run_add m 416 16 _
    _ = run m 16 cfg26 := congrArg (run m 16) prefix26
    _ = cfg27 := segment27
def cfg28 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment28 : run m 16 cfg27 = cfg28 := by rfl
theorem prefix28 : run m 448 (initial inputBits) = cfg28 := by
  calc
    run m 448 (initial inputBits) = run m 16 (run m 432 (initial inputBits)) := trace_run_add m 432 16 _
    _ = run m 16 cfg27 := congrArg (run m 16) prefix27
    _ = cfg28 := segment28
def cfg29 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment29 : run m 16 cfg28 = cfg29 := by rfl
theorem prefix29 : run m 464 (initial inputBits) = cfg29 := by
  calc
    run m 464 (initial inputBits) = run m 16 (run m 448 (initial inputBits)) := trace_run_add m 448 16 _
    _ = run m 16 cfg28 := congrArg (run m 16) prefix28
    _ = cfg29 := segment29
def cfg30 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment30 : run m 16 cfg29 = cfg30 := by rfl
theorem prefix30 : run m 480 (initial inputBits) = cfg30 := by
  calc
    run m 480 (initial inputBits) = run m 16 (run m 464 (initial inputBits)) := trace_run_add m 464 16 _
    _ = run m 16 cfg29 := congrArg (run m 16) prefix29
    _ = cfg30 := segment30
def cfg31 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment31 : run m 16 cfg30 = cfg31 := by rfl
theorem prefix31 : run m 496 (initial inputBits) = cfg31 := by
  calc
    run m 496 (initial inputBits) = run m 16 (run m 480 (initial inputBits)) := trace_run_add m 480 16 _
    _ = run m 16 cfg30 := congrArg (run m 16) prefix30
    _ = cfg31 := segment31
def cfg32 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment32 : run m 16 cfg31 = cfg32 := by rfl
theorem prefix32 : run m 512 (initial inputBits) = cfg32 := by
  calc
    run m 512 (initial inputBits) = run m 16 (run m 496 (initial inputBits)) := trace_run_add m 496 16 _
    _ = run m 16 cfg31 := congrArg (run m 16) prefix31
    _ = cfg32 := segment32
def cfg33 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment33 : run m 16 cfg32 = cfg33 := by rfl
theorem prefix33 : run m 528 (initial inputBits) = cfg33 := by
  calc
    run m 528 (initial inputBits) = run m 16 (run m 512 (initial inputBits)) := trace_run_add m 512 16 _
    _ = run m 16 cfg32 := congrArg (run m 16) prefix32
    _ = cfg33 := segment33
def cfg34 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment34 : run m 16 cfg33 = cfg34 := by rfl
theorem prefix34 : run m 544 (initial inputBits) = cfg34 := by
  calc
    run m 544 (initial inputBits) = run m 16 (run m 528 (initial inputBits)) := trace_run_add m 528 16 _
    _ = run m 16 cfg33 := congrArg (run m 16) prefix33
    _ = cfg34 := segment34
def cfg35 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment35 : run m 16 cfg34 = cfg35 := by rfl
theorem prefix35 : run m 560 (initial inputBits) = cfg35 := by
  calc
    run m 560 (initial inputBits) = run m 16 (run m 544 (initial inputBits)) := trace_run_add m 544 16 _
    _ = run m 16 cfg34 := congrArg (run m 16) prefix34
    _ = cfg35 := segment35
def cfg36 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment36 : run m 16 cfg35 = cfg36 := by rfl
theorem prefix36 : run m 576 (initial inputBits) = cfg36 := by
  calc
    run m 576 (initial inputBits) = run m 16 (run m 560 (initial inputBits)) := trace_run_add m 560 16 _
    _ = run m 16 cfg35 := congrArg (run m 16) prefix35
    _ = cfg36 := segment36
def cfg37 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment37 : run m 16 cfg36 = cfg37 := by rfl
theorem prefix37 : run m 592 (initial inputBits) = cfg37 := by
  calc
    run m 592 (initial inputBits) = run m 16 (run m 576 (initial inputBits)) := trace_run_add m 576 16 _
    _ = run m 16 cfg36 := congrArg (run m 16) prefix36
    _ = cfg37 := segment37
def cfg38 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment38 : run m 16 cfg37 = cfg38 := by rfl
theorem prefix38 : run m 608 (initial inputBits) = cfg38 := by
  calc
    run m 608 (initial inputBits) = run m 16 (run m 592 (initial inputBits)) := trace_run_add m 592 16 _
    _ = run m 16 cfg37 := congrArg (run m 16) prefix37
    _ = cfg38 := segment38
def cfg39 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment39 : run m 16 cfg38 = cfg39 := by rfl
theorem prefix39 : run m 624 (initial inputBits) = cfg39 := by
  calc
    run m 624 (initial inputBits) = run m 16 (run m 608 (initial inputBits)) := trace_run_add m 608 16 _
    _ = run m 16 cfg38 := congrArg (run m 16) prefix38
    _ = cfg39 := segment39
def cfg40 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment40 : run m 16 cfg39 = cfg40 := by rfl
theorem prefix40 : run m 640 (initial inputBits) = cfg40 := by
  calc
    run m 640 (initial inputBits) = run m 16 (run m 624 (initial inputBits)) := trace_run_add m 624 16 _
    _ = run m 16 cfg39 := congrArg (run m 16) prefix39
    _ = cfg40 := segment40
def cfg41 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment41 : run m 16 cfg40 = cfg41 := by rfl
theorem prefix41 : run m 656 (initial inputBits) = cfg41 := by
  calc
    run m 656 (initial inputBits) = run m 16 (run m 640 (initial inputBits)) := trace_run_add m 640 16 _
    _ = run m 16 cfg40 := congrArg (run m 16) prefix40
    _ = cfg41 := segment41
def cfg42 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment42 : run m 16 cfg41 = cfg42 := by rfl
theorem prefix42 : run m 672 (initial inputBits) = cfg42 := by
  calc
    run m 672 (initial inputBits) = run m 16 (run m 656 (initial inputBits)) := trace_run_add m 656 16 _
    _ = run m 16 cfg41 := congrArg (run m 16) prefix41
    _ = cfg42 := segment42
def cfg43 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment43 : run m 16 cfg42 = cfg43 := by rfl
theorem prefix43 : run m 688 (initial inputBits) = cfg43 := by
  calc
    run m 688 (initial inputBits) = run m 16 (run m 672 (initial inputBits)) := trace_run_add m 672 16 _
    _ = run m 16 cfg42 := congrArg (run m 16) prefix42
    _ = cfg43 := segment43
def cfg44 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment44 : run m 16 cfg43 = cfg44 := by rfl
theorem prefix44 : run m 704 (initial inputBits) = cfg44 := by
  calc
    run m 704 (initial inputBits) = run m 16 (run m 688 (initial inputBits)) := trace_run_add m 688 16 _
    _ = run m 16 cfg43 := congrArg (run m 16) prefix43
    _ = cfg44 := segment44
def cfg45 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment45 : run m 16 cfg44 = cfg45 := by rfl
theorem prefix45 : run m 720 (initial inputBits) = cfg45 := by
  calc
    run m 720 (initial inputBits) = run m 16 (run m 704 (initial inputBits)) := trace_run_add m 704 16 _
    _ = run m 16 cfg44 := congrArg (run m 16) prefix44
    _ = cfg45 := segment45
def cfg46 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment46 : run m 16 cfg45 = cfg46 := by rfl
theorem prefix46 : run m 736 (initial inputBits) = cfg46 := by
  calc
    run m 736 (initial inputBits) = run m 16 (run m 720 (initial inputBits)) := trace_run_add m 720 16 _
    _ = run m 16 cfg45 := congrArg (run m 16) prefix45
    _ = cfg46 := segment46
def cfg47 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment47 : run m 16 cfg46 = cfg47 := by rfl
theorem prefix47 : run m 752 (initial inputBits) = cfg47 := by
  calc
    run m 752 (initial inputBits) = run m 16 (run m 736 (initial inputBits)) := trace_run_add m 736 16 _
    _ = run m 16 cfg46 := congrArg (run m 16) prefix46
    _ = cfg47 := segment47
def cfg48 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment48 : run m 16 cfg47 = cfg48 := by rfl
theorem prefix48 : run m 768 (initial inputBits) = cfg48 := by
  calc
    run m 768 (initial inputBits) = run m 16 (run m 752 (initial inputBits)) := trace_run_add m 752 16 _
    _ = run m 16 cfg47 := congrArg (run m 16) prefix47
    _ = cfg48 := segment48
def cfg49 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment49 : run m 16 cfg48 = cfg49 := by rfl
theorem prefix49 : run m 784 (initial inputBits) = cfg49 := by
  calc
    run m 784 (initial inputBits) = run m 16 (run m 768 (initial inputBits)) := trace_run_add m 768 16 _
    _ = run m 16 cfg48 := congrArg (run m 16) prefix48
    _ = cfg49 := segment49
def cfg50 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment50 : run m 16 cfg49 = cfg50 := by rfl
theorem prefix50 : run m 800 (initial inputBits) = cfg50 := by
  calc
    run m 800 (initial inputBits) = run m 16 (run m 784 (initial inputBits)) := trace_run_add m 784 16 _
    _ = run m 16 cfg49 := congrArg (run m 16) prefix49
    _ = cfg50 := segment50
def cfg51 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment51 : run m 16 cfg50 = cfg51 := by rfl
theorem prefix51 : run m 816 (initial inputBits) = cfg51 := by
  calc
    run m 816 (initial inputBits) = run m 16 (run m 800 (initial inputBits)) := trace_run_add m 800 16 _
    _ = run m 16 cfg50 := congrArg (run m 16) prefix50
    _ = cfg51 := segment51
def cfg52 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment52 : run m 16 cfg51 = cfg52 := by rfl
theorem prefix52 : run m 832 (initial inputBits) = cfg52 := by
  calc
    run m 832 (initial inputBits) = run m 16 (run m 816 (initial inputBits)) := trace_run_add m 816 16 _
    _ = run m 16 cfg51 := congrArg (run m 16) prefix51
    _ = cfg52 := segment52
def cfg53 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment53 : run m 16 cfg52 = cfg53 := by rfl
theorem prefix53 : run m 848 (initial inputBits) = cfg53 := by
  calc
    run m 848 (initial inputBits) = run m 16 (run m 832 (initial inputBits)) := trace_run_add m 832 16 _
    _ = run m 16 cfg52 := congrArg (run m 16) prefix52
    _ = cfg53 := segment53
def cfg54 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment54 : run m 16 cfg53 = cfg54 := by rfl
theorem prefix54 : run m 864 (initial inputBits) = cfg54 := by
  calc
    run m 864 (initial inputBits) = run m 16 (run m 848 (initial inputBits)) := trace_run_add m 848 16 _
    _ = run m 16 cfg53 := congrArg (run m 16) prefix53
    _ = cfg54 := segment54
def cfg55 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment55 : run m 16 cfg54 = cfg55 := by rfl
theorem prefix55 : run m 880 (initial inputBits) = cfg55 := by
  calc
    run m 880 (initial inputBits) = run m 16 (run m 864 (initial inputBits)) := trace_run_add m 864 16 _
    _ = run m 16 cfg54 := congrArg (run m 16) prefix54
    _ = cfg55 := segment55
def cfg56 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment56 : run m 16 cfg55 = cfg56 := by rfl
theorem prefix56 : run m 896 (initial inputBits) = cfg56 := by
  calc
    run m 896 (initial inputBits) = run m 16 (run m 880 (initial inputBits)) := trace_run_add m 880 16 _
    _ = run m 16 cfg55 := congrArg (run m 16) prefix55
    _ = cfg56 := segment56
def cfg57 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment57 : run m 16 cfg56 = cfg57 := by rfl
theorem prefix57 : run m 912 (initial inputBits) = cfg57 := by
  calc
    run m 912 (initial inputBits) = run m 16 (run m 896 (initial inputBits)) := trace_run_add m 896 16 _
    _ = run m 16 cfg56 := congrArg (run m 16) prefix56
    _ = cfg57 := segment57
def cfg58 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment58 : run m 16 cfg57 = cfg58 := by rfl
theorem prefix58 : run m 928 (initial inputBits) = cfg58 := by
  calc
    run m 928 (initial inputBits) = run m 16 (run m 912 (initial inputBits)) := trace_run_add m 912 16 _
    _ = run m 16 cfg57 := congrArg (run m 16) prefix57
    _ = cfg58 := segment58
def cfg59 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment59 : run m 16 cfg58 = cfg59 := by rfl
theorem prefix59 : run m 944 (initial inputBits) = cfg59 := by
  calc
    run m 944 (initial inputBits) = run m 16 (run m 928 (initial inputBits)) := trace_run_add m 928 16 _
    _ = run m 16 cfg58 := congrArg (run m 16) prefix58
    _ = cfg59 := segment59
def cfg60 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment60 : run m 16 cfg59 = cfg60 := by rfl
theorem prefix60 : run m 960 (initial inputBits) = cfg60 := by
  calc
    run m 960 (initial inputBits) = run m 16 (run m 944 (initial inputBits)) := trace_run_add m 944 16 _
    _ = run m 16 cfg59 := congrArg (run m 16) prefix59
    _ = cfg60 := segment60
def cfg61 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment61 : run m 16 cfg60 = cfg61 := by rfl
theorem prefix61 : run m 976 (initial inputBits) = cfg61 := by
  calc
    run m 976 (initial inputBits) = run m 16 (run m 960 (initial inputBits)) := trace_run_add m 960 16 _
    _ = run m 16 cfg60 := congrArg (run m 16) prefix60
    _ = cfg61 := segment61
def cfg62 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment62 : run m 16 cfg61 = cfg62 := by rfl
theorem prefix62 : run m 992 (initial inputBits) = cfg62 := by
  calc
    run m 992 (initial inputBits) = run m 16 (run m 976 (initial inputBits)) := trace_run_add m 976 16 _
    _ = run m 16 cfg61 := congrArg (run m 16) prefix61
    _ = cfg62 := segment62
def cfg63 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment63 : run m 16 cfg62 = cfg63 := by rfl
theorem prefix63 : run m 1008 (initial inputBits) = cfg63 := by
  calc
    run m 1008 (initial inputBits) = run m 16 (run m 992 (initial inputBits)) := trace_run_add m 992 16 _
    _ = run m 16 cfg62 := congrArg (run m 16) prefix62
    _ = cfg63 := segment63
def cfg64 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment64 : run m 16 cfg63 = cfg64 := by rfl
theorem prefix64 : run m 1024 (initial inputBits) = cfg64 := by
  calc
    run m 1024 (initial inputBits) = run m 16 (run m 1008 (initial inputBits)) := trace_run_add m 1008 16 _
    _ = run m 16 cfg63 := congrArg (run m 16) prefix63
    _ = cfg64 := segment64
def cfg65 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment65 : run m 16 cfg64 = cfg65 := by rfl
theorem prefix65 : run m 1040 (initial inputBits) = cfg65 := by
  calc
    run m 1040 (initial inputBits) = run m 16 (run m 1024 (initial inputBits)) := trace_run_add m 1024 16 _
    _ = run m 16 cfg64 := congrArg (run m 16) prefix64
    _ = cfg65 := segment65
def cfg66 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment66 : run m 16 cfg65 = cfg66 := by rfl
theorem prefix66 : run m 1056 (initial inputBits) = cfg66 := by
  calc
    run m 1056 (initial inputBits) = run m 16 (run m 1040 (initial inputBits)) := trace_run_add m 1040 16 _
    _ = run m 16 cfg65 := congrArg (run m 16) prefix65
    _ = cfg66 := segment66
def cfg67 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment67 : run m 16 cfg66 = cfg67 := by rfl
theorem prefix67 : run m 1072 (initial inputBits) = cfg67 := by
  calc
    run m 1072 (initial inputBits) = run m 16 (run m 1056 (initial inputBits)) := trace_run_add m 1056 16 _
    _ = run m 16 cfg66 := congrArg (run m 16) prefix66
    _ = cfg67 := segment67
def cfg68 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment68 : run m 16 cfg67 = cfg68 := by rfl
theorem prefix68 : run m 1088 (initial inputBits) = cfg68 := by
  calc
    run m 1088 (initial inputBits) = run m 16 (run m 1072 (initial inputBits)) := trace_run_add m 1072 16 _
    _ = run m 16 cfg67 := congrArg (run m 16) prefix67
    _ = cfg68 := segment68
def cfg69 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment69 : run m 16 cfg68 = cfg69 := by rfl
theorem prefix69 : run m 1104 (initial inputBits) = cfg69 := by
  calc
    run m 1104 (initial inputBits) = run m 16 (run m 1088 (initial inputBits)) := trace_run_add m 1088 16 _
    _ = run m 16 cfg68 := congrArg (run m 16) prefix68
    _ = cfg69 := segment69
def cfg70 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment70 : run m 16 cfg69 = cfg70 := by rfl
theorem prefix70 : run m 1120 (initial inputBits) = cfg70 := by
  calc
    run m 1120 (initial inputBits) = run m 16 (run m 1104 (initial inputBits)) := trace_run_add m 1104 16 _
    _ = run m 16 cfg69 := congrArg (run m 16) prefix69
    _ = cfg70 := segment70
def cfg71 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment71 : run m 16 cfg70 = cfg71 := by rfl
theorem prefix71 : run m 1136 (initial inputBits) = cfg71 := by
  calc
    run m 1136 (initial inputBits) = run m 16 (run m 1120 (initial inputBits)) := trace_run_add m 1120 16 _
    _ = run m 16 cfg70 := congrArg (run m 16) prefix70
    _ = cfg71 := segment71
def cfg72 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment72 : run m 16 cfg71 = cfg72 := by rfl
theorem prefix72 : run m 1152 (initial inputBits) = cfg72 := by
  calc
    run m 1152 (initial inputBits) = run m 16 (run m 1136 (initial inputBits)) := trace_run_add m 1136 16 _
    _ = run m 16 cfg71 := congrArg (run m 16) prefix71
    _ = cfg72 := segment72
def cfg73 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment73 : run m 16 cfg72 = cfg73 := by rfl
theorem prefix73 : run m 1168 (initial inputBits) = cfg73 := by
  calc
    run m 1168 (initial inputBits) = run m 16 (run m 1152 (initial inputBits)) := trace_run_add m 1152 16 _
    _ = run m 16 cfg72 := congrArg (run m 16) prefix72
    _ = cfg73 := segment73
def cfg74 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment74 : run m 16 cfg73 = cfg74 := by rfl
theorem prefix74 : run m 1184 (initial inputBits) = cfg74 := by
  calc
    run m 1184 (initial inputBits) = run m 16 (run m 1168 (initial inputBits)) := trace_run_add m 1168 16 _
    _ = run m 16 cfg73 := congrArg (run m 16) prefix73
    _ = cfg74 := segment74
def cfg75 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment75 : run m 16 cfg74 = cfg75 := by rfl
theorem prefix75 : run m 1200 (initial inputBits) = cfg75 := by
  calc
    run m 1200 (initial inputBits) = run m 16 (run m 1184 (initial inputBits)) := trace_run_add m 1184 16 _
    _ = run m 16 cfg74 := congrArg (run m 16) prefix74
    _ = cfg75 := segment75
def cfg76 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment76 : run m 16 cfg75 = cfg76 := by rfl
theorem prefix76 : run m 1216 (initial inputBits) = cfg76 := by
  calc
    run m 1216 (initial inputBits) = run m 16 (run m 1200 (initial inputBits)) := trace_run_add m 1200 16 _
    _ = run m 16 cfg75 := congrArg (run m 16) prefix75
    _ = cfg76 := segment76
def cfg77 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment77 : run m 16 cfg76 = cfg77 := by rfl
theorem prefix77 : run m 1232 (initial inputBits) = cfg77 := by
  calc
    run m 1232 (initial inputBits) = run m 16 (run m 1216 (initial inputBits)) := trace_run_add m 1216 16 _
    _ = run m 16 cfg76 := congrArg (run m 16) prefix76
    _ = cfg77 := segment77
def cfg78 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment78 : run m 16 cfg77 = cfg78 := by rfl
theorem prefix78 : run m 1248 (initial inputBits) = cfg78 := by
  calc
    run m 1248 (initial inputBits) = run m 16 (run m 1232 (initial inputBits)) := trace_run_add m 1232 16 _
    _ = run m 16 cfg77 := congrArg (run m 16) prefix77
    _ = cfg78 := segment78
def cfg79 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment79 : run m 16 cfg78 = cfg79 := by rfl
theorem prefix79 : run m 1264 (initial inputBits) = cfg79 := by
  calc
    run m 1264 (initial inputBits) = run m 16 (run m 1248 (initial inputBits)) := trace_run_add m 1248 16 _
    _ = run m 16 cfg78 := congrArg (run m 16) prefix78
    _ = cfg79 := segment79
def cfg80 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment80 : run m 16 cfg79 = cfg80 := by rfl
theorem prefix80 : run m 1280 (initial inputBits) = cfg80 := by
  calc
    run m 1280 (initial inputBits) = run m 16 (run m 1264 (initial inputBits)) := trace_run_add m 1264 16 _
    _ = run m 16 cfg79 := congrArg (run m 16) prefix79
    _ = cfg80 := segment80
def cfg81 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment81 : run m 16 cfg80 = cfg81 := by rfl
theorem prefix81 : run m 1296 (initial inputBits) = cfg81 := by
  calc
    run m 1296 (initial inputBits) = run m 16 (run m 1280 (initial inputBits)) := trace_run_add m 1280 16 _
    _ = run m 16 cfg80 := congrArg (run m 16) prefix80
    _ = cfg81 := segment81
def cfg82 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment82 : run m 16 cfg81 = cfg82 := by rfl
theorem prefix82 : run m 1312 (initial inputBits) = cfg82 := by
  calc
    run m 1312 (initial inputBits) = run m 16 (run m 1296 (initial inputBits)) := trace_run_add m 1296 16 _
    _ = run m 16 cfg81 := congrArg (run m 16) prefix81
    _ = cfg82 := segment82
def cfg83 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment83 : run m 16 cfg82 = cfg83 := by rfl
theorem prefix83 : run m 1328 (initial inputBits) = cfg83 := by
  calc
    run m 1328 (initial inputBits) = run m 16 (run m 1312 (initial inputBits)) := trace_run_add m 1312 16 _
    _ = run m 16 cfg82 := congrArg (run m 16) prefix82
    _ = cfg83 := segment83
def cfg84 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment84 : run m 16 cfg83 = cfg84 := by rfl
theorem prefix84 : run m 1344 (initial inputBits) = cfg84 := by
  calc
    run m 1344 (initial inputBits) = run m 16 (run m 1328 (initial inputBits)) := trace_run_add m 1328 16 _
    _ = run m 16 cfg83 := congrArg (run m 16) prefix83
    _ = cfg84 := segment84
def cfg85 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment85 : run m 16 cfg84 = cfg85 := by rfl
theorem prefix85 : run m 1360 (initial inputBits) = cfg85 := by
  calc
    run m 1360 (initial inputBits) = run m 16 (run m 1344 (initial inputBits)) := trace_run_add m 1344 16 _
    _ = run m 16 cfg84 := congrArg (run m 16) prefix84
    _ = cfg85 := segment85
def cfg86 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment86 : run m 16 cfg85 = cfg86 := by rfl
theorem prefix86 : run m 1376 (initial inputBits) = cfg86 := by
  calc
    run m 1376 (initial inputBits) = run m 16 (run m 1360 (initial inputBits)) := trace_run_add m 1360 16 _
    _ = run m 16 cfg85 := congrArg (run m 16) prefix85
    _ = cfg86 := segment86
def cfg87 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment87 : run m 16 cfg86 = cfg87 := by rfl
theorem prefix87 : run m 1392 (initial inputBits) = cfg87 := by
  calc
    run m 1392 (initial inputBits) = run m 16 (run m 1376 (initial inputBits)) := trace_run_add m 1376 16 _
    _ = run m 16 cfg86 := congrArg (run m 16) prefix86
    _ = cfg87 := segment87
def cfg88 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment88 : run m 16 cfg87 = cfg88 := by rfl
theorem prefix88 : run m 1408 (initial inputBits) = cfg88 := by
  calc
    run m 1408 (initial inputBits) = run m 16 (run m 1392 (initial inputBits)) := trace_run_add m 1392 16 _
    _ = run m 16 cfg87 := congrArg (run m 16) prefix87
    _ = cfg88 := segment88
def cfg89 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .blank, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .blank, []⟩⟩
theorem segment89 : run m 16 cfg88 = cfg89 := by rfl
theorem prefix89 : run m 1424 (initial inputBits) = cfg89 := by
  calc
    run m 1424 (initial inputBits) = run m 16 (run m 1408 (initial inputBits)) := trace_run_add m 1408 16 _
    _ = run m 16 cfg88 := congrArg (run m 16) prefix88
    _ = cfg89 := segment89
def cfg90 : Config := ⟨3, ⟨[.zero, .zero, .one, .zero], .one, [.zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.one, .zero, .zero], .one, []⟩⟩
theorem segment90 : run m 11 cfg89 = cfg90 := by rfl
theorem prefix90 : run m 1435 (initial inputBits) = cfg90 := by
  calc
    run m 1435 (initial inputBits) = run m 11 (run m 1424 (initial inputBits)) := trace_run_add m 1424 11 _
    _ = run m 11 cfg89 := congrArg (run m 11) prefix89
    _ = cfg90 := segment90
theorem trace_match : (final m 13 18 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match, prefix90] <;> decide
#print axioms encoding_match
#print axioms trace_match
