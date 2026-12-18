import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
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
theorem budget_eq : 24 * (encode f).length + 1 = 2617 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def cfg13 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment13 : run m 16 cfg12 = cfg13 := by rfl
theorem prefix13 : run m 208 (initial inputBits) = cfg13 := by
  calc
    run m 208 (initial inputBits) = run m 16 (run m 192 (initial inputBits)) := trace_run_add m 192 16 _
    _ = run m 16 cfg12 := congrArg (run m 16) prefix12
    _ = cfg13 := segment13
def cfg14 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment14 : run m 16 cfg13 = cfg14 := by rfl
theorem prefix14 : run m 224 (initial inputBits) = cfg14 := by
  calc
    run m 224 (initial inputBits) = run m 16 (run m 208 (initial inputBits)) := trace_run_add m 208 16 _
    _ = run m 16 cfg13 := congrArg (run m 16) prefix13
    _ = cfg14 := segment14
def cfg15 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment15 : run m 16 cfg14 = cfg15 := by rfl
theorem prefix15 : run m 240 (initial inputBits) = cfg15 := by
  calc
    run m 240 (initial inputBits) = run m 16 (run m 224 (initial inputBits)) := trace_run_add m 224 16 _
    _ = run m 16 cfg14 := congrArg (run m 16) prefix14
    _ = cfg15 := segment15
def cfg16 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment16 : run m 16 cfg15 = cfg16 := by rfl
theorem prefix16 : run m 256 (initial inputBits) = cfg16 := by
  calc
    run m 256 (initial inputBits) = run m 16 (run m 240 (initial inputBits)) := trace_run_add m 240 16 _
    _ = run m 16 cfg15 := congrArg (run m 16) prefix15
    _ = cfg16 := segment16
def cfg17 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment17 : run m 16 cfg16 = cfg17 := by rfl
theorem prefix17 : run m 272 (initial inputBits) = cfg17 := by
  calc
    run m 272 (initial inputBits) = run m 16 (run m 256 (initial inputBits)) := trace_run_add m 256 16 _
    _ = run m 16 cfg16 := congrArg (run m 16) prefix16
    _ = cfg17 := segment17
def cfg18 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment18 : run m 16 cfg17 = cfg18 := by rfl
theorem prefix18 : run m 288 (initial inputBits) = cfg18 := by
  calc
    run m 288 (initial inputBits) = run m 16 (run m 272 (initial inputBits)) := trace_run_add m 272 16 _
    _ = run m 16 cfg17 := congrArg (run m 16) prefix17
    _ = cfg18 := segment18
def cfg19 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment19 : run m 16 cfg18 = cfg19 := by rfl
theorem prefix19 : run m 304 (initial inputBits) = cfg19 := by
  calc
    run m 304 (initial inputBits) = run m 16 (run m 288 (initial inputBits)) := trace_run_add m 288 16 _
    _ = run m 16 cfg18 := congrArg (run m 16) prefix18
    _ = cfg19 := segment19
def cfg20 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment20 : run m 16 cfg19 = cfg20 := by rfl
theorem prefix20 : run m 320 (initial inputBits) = cfg20 := by
  calc
    run m 320 (initial inputBits) = run m 16 (run m 304 (initial inputBits)) := trace_run_add m 304 16 _
    _ = run m 16 cfg19 := congrArg (run m 16) prefix19
    _ = cfg20 := segment20
def cfg21 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment21 : run m 16 cfg20 = cfg21 := by rfl
theorem prefix21 : run m 336 (initial inputBits) = cfg21 := by
  calc
    run m 336 (initial inputBits) = run m 16 (run m 320 (initial inputBits)) := trace_run_add m 320 16 _
    _ = run m 16 cfg20 := congrArg (run m 16) prefix20
    _ = cfg21 := segment21
def cfg22 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment22 : run m 16 cfg21 = cfg22 := by rfl
theorem prefix22 : run m 352 (initial inputBits) = cfg22 := by
  calc
    run m 352 (initial inputBits) = run m 16 (run m 336 (initial inputBits)) := trace_run_add m 336 16 _
    _ = run m 16 cfg21 := congrArg (run m 16) prefix21
    _ = cfg22 := segment22
def cfg23 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment23 : run m 16 cfg22 = cfg23 := by rfl
theorem prefix23 : run m 368 (initial inputBits) = cfg23 := by
  calc
    run m 368 (initial inputBits) = run m 16 (run m 352 (initial inputBits)) := trace_run_add m 352 16 _
    _ = run m 16 cfg22 := congrArg (run m 16) prefix22
    _ = cfg23 := segment23
def cfg24 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment24 : run m 16 cfg23 = cfg24 := by rfl
theorem prefix24 : run m 384 (initial inputBits) = cfg24 := by
  calc
    run m 384 (initial inputBits) = run m 16 (run m 368 (initial inputBits)) := trace_run_add m 368 16 _
    _ = run m 16 cfg23 := congrArg (run m 16) prefix23
    _ = cfg24 := segment24
def cfg25 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment25 : run m 16 cfg24 = cfg25 := by rfl
theorem prefix25 : run m 400 (initial inputBits) = cfg25 := by
  calc
    run m 400 (initial inputBits) = run m 16 (run m 384 (initial inputBits)) := trace_run_add m 384 16 _
    _ = run m 16 cfg24 := congrArg (run m 16) prefix24
    _ = cfg25 := segment25
def cfg26 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment26 : run m 16 cfg25 = cfg26 := by rfl
theorem prefix26 : run m 416 (initial inputBits) = cfg26 := by
  calc
    run m 416 (initial inputBits) = run m 16 (run m 400 (initial inputBits)) := trace_run_add m 400 16 _
    _ = run m 16 cfg25 := congrArg (run m 16) prefix25
    _ = cfg26 := segment26
def cfg27 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment27 : run m 16 cfg26 = cfg27 := by rfl
theorem prefix27 : run m 432 (initial inputBits) = cfg27 := by
  calc
    run m 432 (initial inputBits) = run m 16 (run m 416 (initial inputBits)) := trace_run_add m 416 16 _
    _ = run m 16 cfg26 := congrArg (run m 16) prefix26
    _ = cfg27 := segment27
def cfg28 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment28 : run m 16 cfg27 = cfg28 := by rfl
theorem prefix28 : run m 448 (initial inputBits) = cfg28 := by
  calc
    run m 448 (initial inputBits) = run m 16 (run m 432 (initial inputBits)) := trace_run_add m 432 16 _
    _ = run m 16 cfg27 := congrArg (run m 16) prefix27
    _ = cfg28 := segment28
def cfg29 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment29 : run m 16 cfg28 = cfg29 := by rfl
theorem prefix29 : run m 464 (initial inputBits) = cfg29 := by
  calc
    run m 464 (initial inputBits) = run m 16 (run m 448 (initial inputBits)) := trace_run_add m 448 16 _
    _ = run m 16 cfg28 := congrArg (run m 16) prefix28
    _ = cfg29 := segment29
def cfg30 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment30 : run m 16 cfg29 = cfg30 := by rfl
theorem prefix30 : run m 480 (initial inputBits) = cfg30 := by
  calc
    run m 480 (initial inputBits) = run m 16 (run m 464 (initial inputBits)) := trace_run_add m 464 16 _
    _ = run m 16 cfg29 := congrArg (run m 16) prefix29
    _ = cfg30 := segment30
def cfg31 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment31 : run m 16 cfg30 = cfg31 := by rfl
theorem prefix31 : run m 496 (initial inputBits) = cfg31 := by
  calc
    run m 496 (initial inputBits) = run m 16 (run m 480 (initial inputBits)) := trace_run_add m 480 16 _
    _ = run m 16 cfg30 := congrArg (run m 16) prefix30
    _ = cfg31 := segment31
def cfg32 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment32 : run m 16 cfg31 = cfg32 := by rfl
theorem prefix32 : run m 512 (initial inputBits) = cfg32 := by
  calc
    run m 512 (initial inputBits) = run m 16 (run m 496 (initial inputBits)) := trace_run_add m 496 16 _
    _ = run m 16 cfg31 := congrArg (run m 16) prefix31
    _ = cfg32 := segment32
def cfg33 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment33 : run m 16 cfg32 = cfg33 := by rfl
theorem prefix33 : run m 528 (initial inputBits) = cfg33 := by
  calc
    run m 528 (initial inputBits) = run m 16 (run m 512 (initial inputBits)) := trace_run_add m 512 16 _
    _ = run m 16 cfg32 := congrArg (run m 16) prefix32
    _ = cfg33 := segment33
def cfg34 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment34 : run m 16 cfg33 = cfg34 := by rfl
theorem prefix34 : run m 544 (initial inputBits) = cfg34 := by
  calc
    run m 544 (initial inputBits) = run m 16 (run m 528 (initial inputBits)) := trace_run_add m 528 16 _
    _ = run m 16 cfg33 := congrArg (run m 16) prefix33
    _ = cfg34 := segment34
def cfg35 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment35 : run m 16 cfg34 = cfg35 := by rfl
theorem prefix35 : run m 560 (initial inputBits) = cfg35 := by
  calc
    run m 560 (initial inputBits) = run m 16 (run m 544 (initial inputBits)) := trace_run_add m 544 16 _
    _ = run m 16 cfg34 := congrArg (run m 16) prefix34
    _ = cfg35 := segment35
def cfg36 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment36 : run m 16 cfg35 = cfg36 := by rfl
theorem prefix36 : run m 576 (initial inputBits) = cfg36 := by
  calc
    run m 576 (initial inputBits) = run m 16 (run m 560 (initial inputBits)) := trace_run_add m 560 16 _
    _ = run m 16 cfg35 := congrArg (run m 16) prefix35
    _ = cfg36 := segment36
def cfg37 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment37 : run m 16 cfg36 = cfg37 := by rfl
theorem prefix37 : run m 592 (initial inputBits) = cfg37 := by
  calc
    run m 592 (initial inputBits) = run m 16 (run m 576 (initial inputBits)) := trace_run_add m 576 16 _
    _ = run m 16 cfg36 := congrArg (run m 16) prefix36
    _ = cfg37 := segment37
def cfg38 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment38 : run m 16 cfg37 = cfg38 := by rfl
theorem prefix38 : run m 608 (initial inputBits) = cfg38 := by
  calc
    run m 608 (initial inputBits) = run m 16 (run m 592 (initial inputBits)) := trace_run_add m 592 16 _
    _ = run m 16 cfg37 := congrArg (run m 16) prefix37
    _ = cfg38 := segment38
def cfg39 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment39 : run m 16 cfg38 = cfg39 := by rfl
theorem prefix39 : run m 624 (initial inputBits) = cfg39 := by
  calc
    run m 624 (initial inputBits) = run m 16 (run m 608 (initial inputBits)) := trace_run_add m 608 16 _
    _ = run m 16 cfg38 := congrArg (run m 16) prefix38
    _ = cfg39 := segment39
def cfg40 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment40 : run m 16 cfg39 = cfg40 := by rfl
theorem prefix40 : run m 640 (initial inputBits) = cfg40 := by
  calc
    run m 640 (initial inputBits) = run m 16 (run m 624 (initial inputBits)) := trace_run_add m 624 16 _
    _ = run m 16 cfg39 := congrArg (run m 16) prefix39
    _ = cfg40 := segment40
def cfg41 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment41 : run m 16 cfg40 = cfg41 := by rfl
theorem prefix41 : run m 656 (initial inputBits) = cfg41 := by
  calc
    run m 656 (initial inputBits) = run m 16 (run m 640 (initial inputBits)) := trace_run_add m 640 16 _
    _ = run m 16 cfg40 := congrArg (run m 16) prefix40
    _ = cfg41 := segment41
def cfg42 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment42 : run m 16 cfg41 = cfg42 := by rfl
theorem prefix42 : run m 672 (initial inputBits) = cfg42 := by
  calc
    run m 672 (initial inputBits) = run m 16 (run m 656 (initial inputBits)) := trace_run_add m 656 16 _
    _ = run m 16 cfg41 := congrArg (run m 16) prefix41
    _ = cfg42 := segment42
def cfg43 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment43 : run m 16 cfg42 = cfg43 := by rfl
theorem prefix43 : run m 688 (initial inputBits) = cfg43 := by
  calc
    run m 688 (initial inputBits) = run m 16 (run m 672 (initial inputBits)) := trace_run_add m 672 16 _
    _ = run m 16 cfg42 := congrArg (run m 16) prefix42
    _ = cfg43 := segment43
def cfg44 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment44 : run m 16 cfg43 = cfg44 := by rfl
theorem prefix44 : run m 704 (initial inputBits) = cfg44 := by
  calc
    run m 704 (initial inputBits) = run m 16 (run m 688 (initial inputBits)) := trace_run_add m 688 16 _
    _ = run m 16 cfg43 := congrArg (run m 16) prefix43
    _ = cfg44 := segment44
def cfg45 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment45 : run m 16 cfg44 = cfg45 := by rfl
theorem prefix45 : run m 720 (initial inputBits) = cfg45 := by
  calc
    run m 720 (initial inputBits) = run m 16 (run m 704 (initial inputBits)) := trace_run_add m 704 16 _
    _ = run m 16 cfg44 := congrArg (run m 16) prefix44
    _ = cfg45 := segment45
def cfg46 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment46 : run m 16 cfg45 = cfg46 := by rfl
theorem prefix46 : run m 736 (initial inputBits) = cfg46 := by
  calc
    run m 736 (initial inputBits) = run m 16 (run m 720 (initial inputBits)) := trace_run_add m 720 16 _
    _ = run m 16 cfg45 := congrArg (run m 16) prefix45
    _ = cfg46 := segment46
def cfg47 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment47 : run m 16 cfg46 = cfg47 := by rfl
theorem prefix47 : run m 752 (initial inputBits) = cfg47 := by
  calc
    run m 752 (initial inputBits) = run m 16 (run m 736 (initial inputBits)) := trace_run_add m 736 16 _
    _ = run m 16 cfg46 := congrArg (run m 16) prefix46
    _ = cfg47 := segment47
def cfg48 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment48 : run m 16 cfg47 = cfg48 := by rfl
theorem prefix48 : run m 768 (initial inputBits) = cfg48 := by
  calc
    run m 768 (initial inputBits) = run m 16 (run m 752 (initial inputBits)) := trace_run_add m 752 16 _
    _ = run m 16 cfg47 := congrArg (run m 16) prefix47
    _ = cfg48 := segment48
def cfg49 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment49 : run m 16 cfg48 = cfg49 := by rfl
theorem prefix49 : run m 784 (initial inputBits) = cfg49 := by
  calc
    run m 784 (initial inputBits) = run m 16 (run m 768 (initial inputBits)) := trace_run_add m 768 16 _
    _ = run m 16 cfg48 := congrArg (run m 16) prefix48
    _ = cfg49 := segment49
def cfg50 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment50 : run m 16 cfg49 = cfg50 := by rfl
theorem prefix50 : run m 800 (initial inputBits) = cfg50 := by
  calc
    run m 800 (initial inputBits) = run m 16 (run m 784 (initial inputBits)) := trace_run_add m 784 16 _
    _ = run m 16 cfg49 := congrArg (run m 16) prefix49
    _ = cfg50 := segment50
def cfg51 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment51 : run m 16 cfg50 = cfg51 := by rfl
theorem prefix51 : run m 816 (initial inputBits) = cfg51 := by
  calc
    run m 816 (initial inputBits) = run m 16 (run m 800 (initial inputBits)) := trace_run_add m 800 16 _
    _ = run m 16 cfg50 := congrArg (run m 16) prefix50
    _ = cfg51 := segment51
def cfg52 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment52 : run m 16 cfg51 = cfg52 := by rfl
theorem prefix52 : run m 832 (initial inputBits) = cfg52 := by
  calc
    run m 832 (initial inputBits) = run m 16 (run m 816 (initial inputBits)) := trace_run_add m 816 16 _
    _ = run m 16 cfg51 := congrArg (run m 16) prefix51
    _ = cfg52 := segment52
def cfg53 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment53 : run m 16 cfg52 = cfg53 := by rfl
theorem prefix53 : run m 848 (initial inputBits) = cfg53 := by
  calc
    run m 848 (initial inputBits) = run m 16 (run m 832 (initial inputBits)) := trace_run_add m 832 16 _
    _ = run m 16 cfg52 := congrArg (run m 16) prefix52
    _ = cfg53 := segment53
def cfg54 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment54 : run m 16 cfg53 = cfg54 := by rfl
theorem prefix54 : run m 864 (initial inputBits) = cfg54 := by
  calc
    run m 864 (initial inputBits) = run m 16 (run m 848 (initial inputBits)) := trace_run_add m 848 16 _
    _ = run m 16 cfg53 := congrArg (run m 16) prefix53
    _ = cfg54 := segment54
def cfg55 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment55 : run m 16 cfg54 = cfg55 := by rfl
theorem prefix55 : run m 880 (initial inputBits) = cfg55 := by
  calc
    run m 880 (initial inputBits) = run m 16 (run m 864 (initial inputBits)) := trace_run_add m 864 16 _
    _ = run m 16 cfg54 := congrArg (run m 16) prefix54
    _ = cfg55 := segment55
def cfg56 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment56 : run m 16 cfg55 = cfg56 := by rfl
theorem prefix56 : run m 896 (initial inputBits) = cfg56 := by
  calc
    run m 896 (initial inputBits) = run m 16 (run m 880 (initial inputBits)) := trace_run_add m 880 16 _
    _ = run m 16 cfg55 := congrArg (run m 16) prefix55
    _ = cfg56 := segment56
def cfg57 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment57 : run m 16 cfg56 = cfg57 := by rfl
theorem prefix57 : run m 912 (initial inputBits) = cfg57 := by
  calc
    run m 912 (initial inputBits) = run m 16 (run m 896 (initial inputBits)) := trace_run_add m 896 16 _
    _ = run m 16 cfg56 := congrArg (run m 16) prefix56
    _ = cfg57 := segment57
def cfg58 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment58 : run m 16 cfg57 = cfg58 := by rfl
theorem prefix58 : run m 928 (initial inputBits) = cfg58 := by
  calc
    run m 928 (initial inputBits) = run m 16 (run m 912 (initial inputBits)) := trace_run_add m 912 16 _
    _ = run m 16 cfg57 := congrArg (run m 16) prefix57
    _ = cfg58 := segment58
def cfg59 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment59 : run m 16 cfg58 = cfg59 := by rfl
theorem prefix59 : run m 944 (initial inputBits) = cfg59 := by
  calc
    run m 944 (initial inputBits) = run m 16 (run m 928 (initial inputBits)) := trace_run_add m 928 16 _
    _ = run m 16 cfg58 := congrArg (run m 16) prefix58
    _ = cfg59 := segment59
def cfg60 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment60 : run m 16 cfg59 = cfg60 := by rfl
theorem prefix60 : run m 960 (initial inputBits) = cfg60 := by
  calc
    run m 960 (initial inputBits) = run m 16 (run m 944 (initial inputBits)) := trace_run_add m 944 16 _
    _ = run m 16 cfg59 := congrArg (run m 16) prefix59
    _ = cfg60 := segment60
def cfg61 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment61 : run m 16 cfg60 = cfg61 := by rfl
theorem prefix61 : run m 976 (initial inputBits) = cfg61 := by
  calc
    run m 976 (initial inputBits) = run m 16 (run m 960 (initial inputBits)) := trace_run_add m 960 16 _
    _ = run m 16 cfg60 := congrArg (run m 16) prefix60
    _ = cfg61 := segment61
def cfg62 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment62 : run m 16 cfg61 = cfg62 := by rfl
theorem prefix62 : run m 992 (initial inputBits) = cfg62 := by
  calc
    run m 992 (initial inputBits) = run m 16 (run m 976 (initial inputBits)) := trace_run_add m 976 16 _
    _ = run m 16 cfg61 := congrArg (run m 16) prefix61
    _ = cfg62 := segment62
def cfg63 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment63 : run m 16 cfg62 = cfg63 := by rfl
theorem prefix63 : run m 1008 (initial inputBits) = cfg63 := by
  calc
    run m 1008 (initial inputBits) = run m 16 (run m 992 (initial inputBits)) := trace_run_add m 992 16 _
    _ = run m 16 cfg62 := congrArg (run m 16) prefix62
    _ = cfg63 := segment63
def cfg64 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment64 : run m 16 cfg63 = cfg64 := by rfl
theorem prefix64 : run m 1024 (initial inputBits) = cfg64 := by
  calc
    run m 1024 (initial inputBits) = run m 16 (run m 1008 (initial inputBits)) := trace_run_add m 1008 16 _
    _ = run m 16 cfg63 := congrArg (run m 16) prefix63
    _ = cfg64 := segment64
def cfg65 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment65 : run m 16 cfg64 = cfg65 := by rfl
theorem prefix65 : run m 1040 (initial inputBits) = cfg65 := by
  calc
    run m 1040 (initial inputBits) = run m 16 (run m 1024 (initial inputBits)) := trace_run_add m 1024 16 _
    _ = run m 16 cfg64 := congrArg (run m 16) prefix64
    _ = cfg65 := segment65
def cfg66 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment66 : run m 16 cfg65 = cfg66 := by rfl
theorem prefix66 : run m 1056 (initial inputBits) = cfg66 := by
  calc
    run m 1056 (initial inputBits) = run m 16 (run m 1040 (initial inputBits)) := trace_run_add m 1040 16 _
    _ = run m 16 cfg65 := congrArg (run m 16) prefix65
    _ = cfg66 := segment66
def cfg67 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment67 : run m 16 cfg66 = cfg67 := by rfl
theorem prefix67 : run m 1072 (initial inputBits) = cfg67 := by
  calc
    run m 1072 (initial inputBits) = run m 16 (run m 1056 (initial inputBits)) := trace_run_add m 1056 16 _
    _ = run m 16 cfg66 := congrArg (run m 16) prefix66
    _ = cfg67 := segment67
def cfg68 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment68 : run m 16 cfg67 = cfg68 := by rfl
theorem prefix68 : run m 1088 (initial inputBits) = cfg68 := by
  calc
    run m 1088 (initial inputBits) = run m 16 (run m 1072 (initial inputBits)) := trace_run_add m 1072 16 _
    _ = run m 16 cfg67 := congrArg (run m 16) prefix67
    _ = cfg68 := segment68
def cfg69 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment69 : run m 16 cfg68 = cfg69 := by rfl
theorem prefix69 : run m 1104 (initial inputBits) = cfg69 := by
  calc
    run m 1104 (initial inputBits) = run m 16 (run m 1088 (initial inputBits)) := trace_run_add m 1088 16 _
    _ = run m 16 cfg68 := congrArg (run m 16) prefix68
    _ = cfg69 := segment69
def cfg70 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment70 : run m 16 cfg69 = cfg70 := by rfl
theorem prefix70 : run m 1120 (initial inputBits) = cfg70 := by
  calc
    run m 1120 (initial inputBits) = run m 16 (run m 1104 (initial inputBits)) := trace_run_add m 1104 16 _
    _ = run m 16 cfg69 := congrArg (run m 16) prefix69
    _ = cfg70 := segment70
def cfg71 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment71 : run m 16 cfg70 = cfg71 := by rfl
theorem prefix71 : run m 1136 (initial inputBits) = cfg71 := by
  calc
    run m 1136 (initial inputBits) = run m 16 (run m 1120 (initial inputBits)) := trace_run_add m 1120 16 _
    _ = run m 16 cfg70 := congrArg (run m 16) prefix70
    _ = cfg71 := segment71
def cfg72 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment72 : run m 16 cfg71 = cfg72 := by rfl
theorem prefix72 : run m 1152 (initial inputBits) = cfg72 := by
  calc
    run m 1152 (initial inputBits) = run m 16 (run m 1136 (initial inputBits)) := trace_run_add m 1136 16 _
    _ = run m 16 cfg71 := congrArg (run m 16) prefix71
    _ = cfg72 := segment72
def cfg73 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment73 : run m 16 cfg72 = cfg73 := by rfl
theorem prefix73 : run m 1168 (initial inputBits) = cfg73 := by
  calc
    run m 1168 (initial inputBits) = run m 16 (run m 1152 (initial inputBits)) := trace_run_add m 1152 16 _
    _ = run m 16 cfg72 := congrArg (run m 16) prefix72
    _ = cfg73 := segment73
def cfg74 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment74 : run m 16 cfg73 = cfg74 := by rfl
theorem prefix74 : run m 1184 (initial inputBits) = cfg74 := by
  calc
    run m 1184 (initial inputBits) = run m 16 (run m 1168 (initial inputBits)) := trace_run_add m 1168 16 _
    _ = run m 16 cfg73 := congrArg (run m 16) prefix73
    _ = cfg74 := segment74
def cfg75 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment75 : run m 16 cfg74 = cfg75 := by rfl
theorem prefix75 : run m 1200 (initial inputBits) = cfg75 := by
  calc
    run m 1200 (initial inputBits) = run m 16 (run m 1184 (initial inputBits)) := trace_run_add m 1184 16 _
    _ = run m 16 cfg74 := congrArg (run m 16) prefix74
    _ = cfg75 := segment75
def cfg76 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment76 : run m 16 cfg75 = cfg76 := by rfl
theorem prefix76 : run m 1216 (initial inputBits) = cfg76 := by
  calc
    run m 1216 (initial inputBits) = run m 16 (run m 1200 (initial inputBits)) := trace_run_add m 1200 16 _
    _ = run m 16 cfg75 := congrArg (run m 16) prefix75
    _ = cfg76 := segment76
def cfg77 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment77 : run m 16 cfg76 = cfg77 := by rfl
theorem prefix77 : run m 1232 (initial inputBits) = cfg77 := by
  calc
    run m 1232 (initial inputBits) = run m 16 (run m 1216 (initial inputBits)) := trace_run_add m 1216 16 _
    _ = run m 16 cfg76 := congrArg (run m 16) prefix76
    _ = cfg77 := segment77
def cfg78 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment78 : run m 16 cfg77 = cfg78 := by rfl
theorem prefix78 : run m 1248 (initial inputBits) = cfg78 := by
  calc
    run m 1248 (initial inputBits) = run m 16 (run m 1232 (initial inputBits)) := trace_run_add m 1232 16 _
    _ = run m 16 cfg77 := congrArg (run m 16) prefix77
    _ = cfg78 := segment78
def cfg79 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment79 : run m 16 cfg78 = cfg79 := by rfl
theorem prefix79 : run m 1264 (initial inputBits) = cfg79 := by
  calc
    run m 1264 (initial inputBits) = run m 16 (run m 1248 (initial inputBits)) := trace_run_add m 1248 16 _
    _ = run m 16 cfg78 := congrArg (run m 16) prefix78
    _ = cfg79 := segment79
def cfg80 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment80 : run m 16 cfg79 = cfg80 := by rfl
theorem prefix80 : run m 1280 (initial inputBits) = cfg80 := by
  calc
    run m 1280 (initial inputBits) = run m 16 (run m 1264 (initial inputBits)) := trace_run_add m 1264 16 _
    _ = run m 16 cfg79 := congrArg (run m 16) prefix79
    _ = cfg80 := segment80
def cfg81 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment81 : run m 16 cfg80 = cfg81 := by rfl
theorem prefix81 : run m 1296 (initial inputBits) = cfg81 := by
  calc
    run m 1296 (initial inputBits) = run m 16 (run m 1280 (initial inputBits)) := trace_run_add m 1280 16 _
    _ = run m 16 cfg80 := congrArg (run m 16) prefix80
    _ = cfg81 := segment81
def cfg82 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment82 : run m 16 cfg81 = cfg82 := by rfl
theorem prefix82 : run m 1312 (initial inputBits) = cfg82 := by
  calc
    run m 1312 (initial inputBits) = run m 16 (run m 1296 (initial inputBits)) := trace_run_add m 1296 16 _
    _ = run m 16 cfg81 := congrArg (run m 16) prefix81
    _ = cfg82 := segment82
def cfg83 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment83 : run m 16 cfg82 = cfg83 := by rfl
theorem prefix83 : run m 1328 (initial inputBits) = cfg83 := by
  calc
    run m 1328 (initial inputBits) = run m 16 (run m 1312 (initial inputBits)) := trace_run_add m 1312 16 _
    _ = run m 16 cfg82 := congrArg (run m 16) prefix82
    _ = cfg83 := segment83
def cfg84 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment84 : run m 16 cfg83 = cfg84 := by rfl
theorem prefix84 : run m 1344 (initial inputBits) = cfg84 := by
  calc
    run m 1344 (initial inputBits) = run m 16 (run m 1328 (initial inputBits)) := trace_run_add m 1328 16 _
    _ = run m 16 cfg83 := congrArg (run m 16) prefix83
    _ = cfg84 := segment84
def cfg85 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment85 : run m 16 cfg84 = cfg85 := by rfl
theorem prefix85 : run m 1360 (initial inputBits) = cfg85 := by
  calc
    run m 1360 (initial inputBits) = run m 16 (run m 1344 (initial inputBits)) := trace_run_add m 1344 16 _
    _ = run m 16 cfg84 := congrArg (run m 16) prefix84
    _ = cfg85 := segment85
def cfg86 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment86 : run m 16 cfg85 = cfg86 := by rfl
theorem prefix86 : run m 1376 (initial inputBits) = cfg86 := by
  calc
    run m 1376 (initial inputBits) = run m 16 (run m 1360 (initial inputBits)) := trace_run_add m 1360 16 _
    _ = run m 16 cfg85 := congrArg (run m 16) prefix85
    _ = cfg86 := segment86
def cfg87 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment87 : run m 16 cfg86 = cfg87 := by rfl
theorem prefix87 : run m 1392 (initial inputBits) = cfg87 := by
  calc
    run m 1392 (initial inputBits) = run m 16 (run m 1376 (initial inputBits)) := trace_run_add m 1376 16 _
    _ = run m 16 cfg86 := congrArg (run m 16) prefix86
    _ = cfg87 := segment87
def cfg88 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment88 : run m 16 cfg87 = cfg88 := by rfl
theorem prefix88 : run m 1408 (initial inputBits) = cfg88 := by
  calc
    run m 1408 (initial inputBits) = run m 16 (run m 1392 (initial inputBits)) := trace_run_add m 1392 16 _
    _ = run m 16 cfg87 := congrArg (run m 16) prefix87
    _ = cfg88 := segment88
def cfg89 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment89 : run m 16 cfg88 = cfg89 := by rfl
theorem prefix89 : run m 1424 (initial inputBits) = cfg89 := by
  calc
    run m 1424 (initial inputBits) = run m 16 (run m 1408 (initial inputBits)) := trace_run_add m 1408 16 _
    _ = run m 16 cfg88 := congrArg (run m 16) prefix88
    _ = cfg89 := segment89
def cfg90 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment90 : run m 16 cfg89 = cfg90 := by rfl
theorem prefix90 : run m 1440 (initial inputBits) = cfg90 := by
  calc
    run m 1440 (initial inputBits) = run m 16 (run m 1424 (initial inputBits)) := trace_run_add m 1424 16 _
    _ = run m 16 cfg89 := congrArg (run m 16) prefix89
    _ = cfg90 := segment90
def cfg91 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment91 : run m 16 cfg90 = cfg91 := by rfl
theorem prefix91 : run m 1456 (initial inputBits) = cfg91 := by
  calc
    run m 1456 (initial inputBits) = run m 16 (run m 1440 (initial inputBits)) := trace_run_add m 1440 16 _
    _ = run m 16 cfg90 := congrArg (run m 16) prefix90
    _ = cfg91 := segment91
def cfg92 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment92 : run m 16 cfg91 = cfg92 := by rfl
theorem prefix92 : run m 1472 (initial inputBits) = cfg92 := by
  calc
    run m 1472 (initial inputBits) = run m 16 (run m 1456 (initial inputBits)) := trace_run_add m 1456 16 _
    _ = run m 16 cfg91 := congrArg (run m 16) prefix91
    _ = cfg92 := segment92
def cfg93 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment93 : run m 16 cfg92 = cfg93 := by rfl
theorem prefix93 : run m 1488 (initial inputBits) = cfg93 := by
  calc
    run m 1488 (initial inputBits) = run m 16 (run m 1472 (initial inputBits)) := trace_run_add m 1472 16 _
    _ = run m 16 cfg92 := congrArg (run m 16) prefix92
    _ = cfg93 := segment93
def cfg94 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment94 : run m 16 cfg93 = cfg94 := by rfl
theorem prefix94 : run m 1504 (initial inputBits) = cfg94 := by
  calc
    run m 1504 (initial inputBits) = run m 16 (run m 1488 (initial inputBits)) := trace_run_add m 1488 16 _
    _ = run m 16 cfg93 := congrArg (run m 16) prefix93
    _ = cfg94 := segment94
def cfg95 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment95 : run m 16 cfg94 = cfg95 := by rfl
theorem prefix95 : run m 1520 (initial inputBits) = cfg95 := by
  calc
    run m 1520 (initial inputBits) = run m 16 (run m 1504 (initial inputBits)) := trace_run_add m 1504 16 _
    _ = run m 16 cfg94 := congrArg (run m 16) prefix94
    _ = cfg95 := segment95
def cfg96 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment96 : run m 16 cfg95 = cfg96 := by rfl
theorem prefix96 : run m 1536 (initial inputBits) = cfg96 := by
  calc
    run m 1536 (initial inputBits) = run m 16 (run m 1520 (initial inputBits)) := trace_run_add m 1520 16 _
    _ = run m 16 cfg95 := congrArg (run m 16) prefix95
    _ = cfg96 := segment96
def cfg97 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment97 : run m 16 cfg96 = cfg97 := by rfl
theorem prefix97 : run m 1552 (initial inputBits) = cfg97 := by
  calc
    run m 1552 (initial inputBits) = run m 16 (run m 1536 (initial inputBits)) := trace_run_add m 1536 16 _
    _ = run m 16 cfg96 := congrArg (run m 16) prefix96
    _ = cfg97 := segment97
def cfg98 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment98 : run m 16 cfg97 = cfg98 := by rfl
theorem prefix98 : run m 1568 (initial inputBits) = cfg98 := by
  calc
    run m 1568 (initial inputBits) = run m 16 (run m 1552 (initial inputBits)) := trace_run_add m 1552 16 _
    _ = run m 16 cfg97 := congrArg (run m 16) prefix97
    _ = cfg98 := segment98
def cfg99 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment99 : run m 16 cfg98 = cfg99 := by rfl
theorem prefix99 : run m 1584 (initial inputBits) = cfg99 := by
  calc
    run m 1584 (initial inputBits) = run m 16 (run m 1568 (initial inputBits)) := trace_run_add m 1568 16 _
    _ = run m 16 cfg98 := congrArg (run m 16) prefix98
    _ = cfg99 := segment99
def cfg100 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment100 : run m 16 cfg99 = cfg100 := by rfl
theorem prefix100 : run m 1600 (initial inputBits) = cfg100 := by
  calc
    run m 1600 (initial inputBits) = run m 16 (run m 1584 (initial inputBits)) := trace_run_add m 1584 16 _
    _ = run m 16 cfg99 := congrArg (run m 16) prefix99
    _ = cfg100 := segment100
def cfg101 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment101 : run m 16 cfg100 = cfg101 := by rfl
theorem prefix101 : run m 1616 (initial inputBits) = cfg101 := by
  calc
    run m 1616 (initial inputBits) = run m 16 (run m 1600 (initial inputBits)) := trace_run_add m 1600 16 _
    _ = run m 16 cfg100 := congrArg (run m 16) prefix100
    _ = cfg101 := segment101
def cfg102 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment102 : run m 16 cfg101 = cfg102 := by rfl
theorem prefix102 : run m 1632 (initial inputBits) = cfg102 := by
  calc
    run m 1632 (initial inputBits) = run m 16 (run m 1616 (initial inputBits)) := trace_run_add m 1616 16 _
    _ = run m 16 cfg101 := congrArg (run m 16) prefix101
    _ = cfg102 := segment102
def cfg103 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment103 : run m 16 cfg102 = cfg103 := by rfl
theorem prefix103 : run m 1648 (initial inputBits) = cfg103 := by
  calc
    run m 1648 (initial inputBits) = run m 16 (run m 1632 (initial inputBits)) := trace_run_add m 1632 16 _
    _ = run m 16 cfg102 := congrArg (run m 16) prefix102
    _ = cfg103 := segment103
def cfg104 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment104 : run m 16 cfg103 = cfg104 := by rfl
theorem prefix104 : run m 1664 (initial inputBits) = cfg104 := by
  calc
    run m 1664 (initial inputBits) = run m 16 (run m 1648 (initial inputBits)) := trace_run_add m 1648 16 _
    _ = run m 16 cfg103 := congrArg (run m 16) prefix103
    _ = cfg104 := segment104
def cfg105 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment105 : run m 16 cfg104 = cfg105 := by rfl
theorem prefix105 : run m 1680 (initial inputBits) = cfg105 := by
  calc
    run m 1680 (initial inputBits) = run m 16 (run m 1664 (initial inputBits)) := trace_run_add m 1664 16 _
    _ = run m 16 cfg104 := congrArg (run m 16) prefix104
    _ = cfg105 := segment105
def cfg106 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment106 : run m 16 cfg105 = cfg106 := by rfl
theorem prefix106 : run m 1696 (initial inputBits) = cfg106 := by
  calc
    run m 1696 (initial inputBits) = run m 16 (run m 1680 (initial inputBits)) := trace_run_add m 1680 16 _
    _ = run m 16 cfg105 := congrArg (run m 16) prefix105
    _ = cfg106 := segment106
def cfg107 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment107 : run m 16 cfg106 = cfg107 := by rfl
theorem prefix107 : run m 1712 (initial inputBits) = cfg107 := by
  calc
    run m 1712 (initial inputBits) = run m 16 (run m 1696 (initial inputBits)) := trace_run_add m 1696 16 _
    _ = run m 16 cfg106 := congrArg (run m 16) prefix106
    _ = cfg107 := segment107
def cfg108 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment108 : run m 16 cfg107 = cfg108 := by rfl
theorem prefix108 : run m 1728 (initial inputBits) = cfg108 := by
  calc
    run m 1728 (initial inputBits) = run m 16 (run m 1712 (initial inputBits)) := trace_run_add m 1712 16 _
    _ = run m 16 cfg107 := congrArg (run m 16) prefix107
    _ = cfg108 := segment108
def cfg109 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment109 : run m 16 cfg108 = cfg109 := by rfl
theorem prefix109 : run m 1744 (initial inputBits) = cfg109 := by
  calc
    run m 1744 (initial inputBits) = run m 16 (run m 1728 (initial inputBits)) := trace_run_add m 1728 16 _
    _ = run m 16 cfg108 := congrArg (run m 16) prefix108
    _ = cfg109 := segment109
def cfg110 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment110 : run m 16 cfg109 = cfg110 := by rfl
theorem prefix110 : run m 1760 (initial inputBits) = cfg110 := by
  calc
    run m 1760 (initial inputBits) = run m 16 (run m 1744 (initial inputBits)) := trace_run_add m 1744 16 _
    _ = run m 16 cfg109 := congrArg (run m 16) prefix109
    _ = cfg110 := segment110
def cfg111 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment111 : run m 16 cfg110 = cfg111 := by rfl
theorem prefix111 : run m 1776 (initial inputBits) = cfg111 := by
  calc
    run m 1776 (initial inputBits) = run m 16 (run m 1760 (initial inputBits)) := trace_run_add m 1760 16 _
    _ = run m 16 cfg110 := congrArg (run m 16) prefix110
    _ = cfg111 := segment111
def cfg112 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment112 : run m 16 cfg111 = cfg112 := by rfl
theorem prefix112 : run m 1792 (initial inputBits) = cfg112 := by
  calc
    run m 1792 (initial inputBits) = run m 16 (run m 1776 (initial inputBits)) := trace_run_add m 1776 16 _
    _ = run m 16 cfg111 := congrArg (run m 16) prefix111
    _ = cfg112 := segment112
def cfg113 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment113 : run m 16 cfg112 = cfg113 := by rfl
theorem prefix113 : run m 1808 (initial inputBits) = cfg113 := by
  calc
    run m 1808 (initial inputBits) = run m 16 (run m 1792 (initial inputBits)) := trace_run_add m 1792 16 _
    _ = run m 16 cfg112 := congrArg (run m 16) prefix112
    _ = cfg113 := segment113
def cfg114 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment114 : run m 16 cfg113 = cfg114 := by rfl
theorem prefix114 : run m 1824 (initial inputBits) = cfg114 := by
  calc
    run m 1824 (initial inputBits) = run m 16 (run m 1808 (initial inputBits)) := trace_run_add m 1808 16 _
    _ = run m 16 cfg113 := congrArg (run m 16) prefix113
    _ = cfg114 := segment114
def cfg115 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment115 : run m 16 cfg114 = cfg115 := by rfl
theorem prefix115 : run m 1840 (initial inputBits) = cfg115 := by
  calc
    run m 1840 (initial inputBits) = run m 16 (run m 1824 (initial inputBits)) := trace_run_add m 1824 16 _
    _ = run m 16 cfg114 := congrArg (run m 16) prefix114
    _ = cfg115 := segment115
def cfg116 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment116 : run m 16 cfg115 = cfg116 := by rfl
theorem prefix116 : run m 1856 (initial inputBits) = cfg116 := by
  calc
    run m 1856 (initial inputBits) = run m 16 (run m 1840 (initial inputBits)) := trace_run_add m 1840 16 _
    _ = run m 16 cfg115 := congrArg (run m 16) prefix115
    _ = cfg116 := segment116
def cfg117 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment117 : run m 16 cfg116 = cfg117 := by rfl
theorem prefix117 : run m 1872 (initial inputBits) = cfg117 := by
  calc
    run m 1872 (initial inputBits) = run m 16 (run m 1856 (initial inputBits)) := trace_run_add m 1856 16 _
    _ = run m 16 cfg116 := congrArg (run m 16) prefix116
    _ = cfg117 := segment117
def cfg118 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment118 : run m 16 cfg117 = cfg118 := by rfl
theorem prefix118 : run m 1888 (initial inputBits) = cfg118 := by
  calc
    run m 1888 (initial inputBits) = run m 16 (run m 1872 (initial inputBits)) := trace_run_add m 1872 16 _
    _ = run m 16 cfg117 := congrArg (run m 16) prefix117
    _ = cfg118 := segment118
def cfg119 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment119 : run m 16 cfg118 = cfg119 := by rfl
theorem prefix119 : run m 1904 (initial inputBits) = cfg119 := by
  calc
    run m 1904 (initial inputBits) = run m 16 (run m 1888 (initial inputBits)) := trace_run_add m 1888 16 _
    _ = run m 16 cfg118 := congrArg (run m 16) prefix118
    _ = cfg119 := segment119
def cfg120 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment120 : run m 16 cfg119 = cfg120 := by rfl
theorem prefix120 : run m 1920 (initial inputBits) = cfg120 := by
  calc
    run m 1920 (initial inputBits) = run m 16 (run m 1904 (initial inputBits)) := trace_run_add m 1904 16 _
    _ = run m 16 cfg119 := congrArg (run m 16) prefix119
    _ = cfg120 := segment120
def cfg121 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment121 : run m 16 cfg120 = cfg121 := by rfl
theorem prefix121 : run m 1936 (initial inputBits) = cfg121 := by
  calc
    run m 1936 (initial inputBits) = run m 16 (run m 1920 (initial inputBits)) := trace_run_add m 1920 16 _
    _ = run m 16 cfg120 := congrArg (run m 16) prefix120
    _ = cfg121 := segment121
def cfg122 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment122 : run m 16 cfg121 = cfg122 := by rfl
theorem prefix122 : run m 1952 (initial inputBits) = cfg122 := by
  calc
    run m 1952 (initial inputBits) = run m 16 (run m 1936 (initial inputBits)) := trace_run_add m 1936 16 _
    _ = run m 16 cfg121 := congrArg (run m 16) prefix121
    _ = cfg122 := segment122
def cfg123 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment123 : run m 16 cfg122 = cfg123 := by rfl
theorem prefix123 : run m 1968 (initial inputBits) = cfg123 := by
  calc
    run m 1968 (initial inputBits) = run m 16 (run m 1952 (initial inputBits)) := trace_run_add m 1952 16 _
    _ = run m 16 cfg122 := congrArg (run m 16) prefix122
    _ = cfg123 := segment123
def cfg124 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment124 : run m 16 cfg123 = cfg124 := by rfl
theorem prefix124 : run m 1984 (initial inputBits) = cfg124 := by
  calc
    run m 1984 (initial inputBits) = run m 16 (run m 1968 (initial inputBits)) := trace_run_add m 1968 16 _
    _ = run m 16 cfg123 := congrArg (run m 16) prefix123
    _ = cfg124 := segment124
def cfg125 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment125 : run m 16 cfg124 = cfg125 := by rfl
theorem prefix125 : run m 2000 (initial inputBits) = cfg125 := by
  calc
    run m 2000 (initial inputBits) = run m 16 (run m 1984 (initial inputBits)) := trace_run_add m 1984 16 _
    _ = run m 16 cfg124 := congrArg (run m 16) prefix124
    _ = cfg125 := segment125
def cfg126 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment126 : run m 16 cfg125 = cfg126 := by rfl
theorem prefix126 : run m 2016 (initial inputBits) = cfg126 := by
  calc
    run m 2016 (initial inputBits) = run m 16 (run m 2000 (initial inputBits)) := trace_run_add m 2000 16 _
    _ = run m 16 cfg125 := congrArg (run m 16) prefix125
    _ = cfg126 := segment126
def cfg127 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment127 : run m 16 cfg126 = cfg127 := by rfl
theorem prefix127 : run m 2032 (initial inputBits) = cfg127 := by
  calc
    run m 2032 (initial inputBits) = run m 16 (run m 2016 (initial inputBits)) := trace_run_add m 2016 16 _
    _ = run m 16 cfg126 := congrArg (run m 16) prefix126
    _ = cfg127 := segment127
def cfg128 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment128 : run m 16 cfg127 = cfg128 := by rfl
theorem prefix128 : run m 2048 (initial inputBits) = cfg128 := by
  calc
    run m 2048 (initial inputBits) = run m 16 (run m 2032 (initial inputBits)) := trace_run_add m 2032 16 _
    _ = run m 16 cfg127 := congrArg (run m 16) prefix127
    _ = cfg128 := segment128
def cfg129 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment129 : run m 16 cfg128 = cfg129 := by rfl
theorem prefix129 : run m 2064 (initial inputBits) = cfg129 := by
  calc
    run m 2064 (initial inputBits) = run m 16 (run m 2048 (initial inputBits)) := trace_run_add m 2048 16 _
    _ = run m 16 cfg128 := congrArg (run m 16) prefix128
    _ = cfg129 := segment129
def cfg130 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment130 : run m 16 cfg129 = cfg130 := by rfl
theorem prefix130 : run m 2080 (initial inputBits) = cfg130 := by
  calc
    run m 2080 (initial inputBits) = run m 16 (run m 2064 (initial inputBits)) := trace_run_add m 2064 16 _
    _ = run m 16 cfg129 := congrArg (run m 16) prefix129
    _ = cfg130 := segment130
def cfg131 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment131 : run m 16 cfg130 = cfg131 := by rfl
theorem prefix131 : run m 2096 (initial inputBits) = cfg131 := by
  calc
    run m 2096 (initial inputBits) = run m 16 (run m 2080 (initial inputBits)) := trace_run_add m 2080 16 _
    _ = run m 16 cfg130 := congrArg (run m 16) prefix130
    _ = cfg131 := segment131
def cfg132 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment132 : run m 16 cfg131 = cfg132 := by rfl
theorem prefix132 : run m 2112 (initial inputBits) = cfg132 := by
  calc
    run m 2112 (initial inputBits) = run m 16 (run m 2096 (initial inputBits)) := trace_run_add m 2096 16 _
    _ = run m 16 cfg131 := congrArg (run m 16) prefix131
    _ = cfg132 := segment132
def cfg133 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment133 : run m 16 cfg132 = cfg133 := by rfl
theorem prefix133 : run m 2128 (initial inputBits) = cfg133 := by
  calc
    run m 2128 (initial inputBits) = run m 16 (run m 2112 (initial inputBits)) := trace_run_add m 2112 16 _
    _ = run m 16 cfg132 := congrArg (run m 16) prefix132
    _ = cfg133 := segment133
def cfg134 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment134 : run m 16 cfg133 = cfg134 := by rfl
theorem prefix134 : run m 2144 (initial inputBits) = cfg134 := by
  calc
    run m 2144 (initial inputBits) = run m 16 (run m 2128 (initial inputBits)) := trace_run_add m 2128 16 _
    _ = run m 16 cfg133 := congrArg (run m 16) prefix133
    _ = cfg134 := segment134
def cfg135 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment135 : run m 16 cfg134 = cfg135 := by rfl
theorem prefix135 : run m 2160 (initial inputBits) = cfg135 := by
  calc
    run m 2160 (initial inputBits) = run m 16 (run m 2144 (initial inputBits)) := trace_run_add m 2144 16 _
    _ = run m 16 cfg134 := congrArg (run m 16) prefix134
    _ = cfg135 := segment135
def cfg136 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment136 : run m 16 cfg135 = cfg136 := by rfl
theorem prefix136 : run m 2176 (initial inputBits) = cfg136 := by
  calc
    run m 2176 (initial inputBits) = run m 16 (run m 2160 (initial inputBits)) := trace_run_add m 2160 16 _
    _ = run m 16 cfg135 := congrArg (run m 16) prefix135
    _ = cfg136 := segment136
def cfg137 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment137 : run m 16 cfg136 = cfg137 := by rfl
theorem prefix137 : run m 2192 (initial inputBits) = cfg137 := by
  calc
    run m 2192 (initial inputBits) = run m 16 (run m 2176 (initial inputBits)) := trace_run_add m 2176 16 _
    _ = run m 16 cfg136 := congrArg (run m 16) prefix136
    _ = cfg137 := segment137
def cfg138 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment138 : run m 16 cfg137 = cfg138 := by rfl
theorem prefix138 : run m 2208 (initial inputBits) = cfg138 := by
  calc
    run m 2208 (initial inputBits) = run m 16 (run m 2192 (initial inputBits)) := trace_run_add m 2192 16 _
    _ = run m 16 cfg137 := congrArg (run m 16) prefix137
    _ = cfg138 := segment138
def cfg139 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment139 : run m 16 cfg138 = cfg139 := by rfl
theorem prefix139 : run m 2224 (initial inputBits) = cfg139 := by
  calc
    run m 2224 (initial inputBits) = run m 16 (run m 2208 (initial inputBits)) := trace_run_add m 2208 16 _
    _ = run m 16 cfg138 := congrArg (run m 16) prefix138
    _ = cfg139 := segment139
def cfg140 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment140 : run m 16 cfg139 = cfg140 := by rfl
theorem prefix140 : run m 2240 (initial inputBits) = cfg140 := by
  calc
    run m 2240 (initial inputBits) = run m 16 (run m 2224 (initial inputBits)) := trace_run_add m 2224 16 _
    _ = run m 16 cfg139 := congrArg (run m 16) prefix139
    _ = cfg140 := segment140
def cfg141 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment141 : run m 16 cfg140 = cfg141 := by rfl
theorem prefix141 : run m 2256 (initial inputBits) = cfg141 := by
  calc
    run m 2256 (initial inputBits) = run m 16 (run m 2240 (initial inputBits)) := trace_run_add m 2240 16 _
    _ = run m 16 cfg140 := congrArg (run m 16) prefix140
    _ = cfg141 := segment141
def cfg142 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment142 : run m 16 cfg141 = cfg142 := by rfl
theorem prefix142 : run m 2272 (initial inputBits) = cfg142 := by
  calc
    run m 2272 (initial inputBits) = run m 16 (run m 2256 (initial inputBits)) := trace_run_add m 2256 16 _
    _ = run m 16 cfg141 := congrArg (run m 16) prefix141
    _ = cfg142 := segment142
def cfg143 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment143 : run m 16 cfg142 = cfg143 := by rfl
theorem prefix143 : run m 2288 (initial inputBits) = cfg143 := by
  calc
    run m 2288 (initial inputBits) = run m 16 (run m 2272 (initial inputBits)) := trace_run_add m 2272 16 _
    _ = run m 16 cfg142 := congrArg (run m 16) prefix142
    _ = cfg143 := segment143
def cfg144 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment144 : run m 16 cfg143 = cfg144 := by rfl
theorem prefix144 : run m 2304 (initial inputBits) = cfg144 := by
  calc
    run m 2304 (initial inputBits) = run m 16 (run m 2288 (initial inputBits)) := trace_run_add m 2288 16 _
    _ = run m 16 cfg143 := congrArg (run m 16) prefix143
    _ = cfg144 := segment144
def cfg145 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment145 : run m 16 cfg144 = cfg145 := by rfl
theorem prefix145 : run m 2320 (initial inputBits) = cfg145 := by
  calc
    run m 2320 (initial inputBits) = run m 16 (run m 2304 (initial inputBits)) := trace_run_add m 2304 16 _
    _ = run m 16 cfg144 := congrArg (run m 16) prefix144
    _ = cfg145 := segment145
def cfg146 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment146 : run m 16 cfg145 = cfg146 := by rfl
theorem prefix146 : run m 2336 (initial inputBits) = cfg146 := by
  calc
    run m 2336 (initial inputBits) = run m 16 (run m 2320 (initial inputBits)) := trace_run_add m 2320 16 _
    _ = run m 16 cfg145 := congrArg (run m 16) prefix145
    _ = cfg146 := segment146
def cfg147 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment147 : run m 16 cfg146 = cfg147 := by rfl
theorem prefix147 : run m 2352 (initial inputBits) = cfg147 := by
  calc
    run m 2352 (initial inputBits) = run m 16 (run m 2336 (initial inputBits)) := trace_run_add m 2336 16 _
    _ = run m 16 cfg146 := congrArg (run m 16) prefix146
    _ = cfg147 := segment147
def cfg148 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment148 : run m 16 cfg147 = cfg148 := by rfl
theorem prefix148 : run m 2368 (initial inputBits) = cfg148 := by
  calc
    run m 2368 (initial inputBits) = run m 16 (run m 2352 (initial inputBits)) := trace_run_add m 2352 16 _
    _ = run m 16 cfg147 := congrArg (run m 16) prefix147
    _ = cfg148 := segment148
def cfg149 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment149 : run m 16 cfg148 = cfg149 := by rfl
theorem prefix149 : run m 2384 (initial inputBits) = cfg149 := by
  calc
    run m 2384 (initial inputBits) = run m 16 (run m 2368 (initial inputBits)) := trace_run_add m 2368 16 _
    _ = run m 16 cfg148 := congrArg (run m 16) prefix148
    _ = cfg149 := segment149
def cfg150 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment150 : run m 16 cfg149 = cfg150 := by rfl
theorem prefix150 : run m 2400 (initial inputBits) = cfg150 := by
  calc
    run m 2400 (initial inputBits) = run m 16 (run m 2384 (initial inputBits)) := trace_run_add m 2384 16 _
    _ = run m 16 cfg149 := congrArg (run m 16) prefix149
    _ = cfg150 := segment150
def cfg151 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment151 : run m 16 cfg150 = cfg151 := by rfl
theorem prefix151 : run m 2416 (initial inputBits) = cfg151 := by
  calc
    run m 2416 (initial inputBits) = run m 16 (run m 2400 (initial inputBits)) := trace_run_add m 2400 16 _
    _ = run m 16 cfg150 := congrArg (run m 16) prefix150
    _ = cfg151 := segment151
def cfg152 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment152 : run m 16 cfg151 = cfg152 := by rfl
theorem prefix152 : run m 2432 (initial inputBits) = cfg152 := by
  calc
    run m 2432 (initial inputBits) = run m 16 (run m 2416 (initial inputBits)) := trace_run_add m 2416 16 _
    _ = run m 16 cfg151 := congrArg (run m 16) prefix151
    _ = cfg152 := segment152
def cfg153 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment153 : run m 16 cfg152 = cfg153 := by rfl
theorem prefix153 : run m 2448 (initial inputBits) = cfg153 := by
  calc
    run m 2448 (initial inputBits) = run m 16 (run m 2432 (initial inputBits)) := trace_run_add m 2432 16 _
    _ = run m 16 cfg152 := congrArg (run m 16) prefix152
    _ = cfg153 := segment153
def cfg154 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment154 : run m 16 cfg153 = cfg154 := by rfl
theorem prefix154 : run m 2464 (initial inputBits) = cfg154 := by
  calc
    run m 2464 (initial inputBits) = run m 16 (run m 2448 (initial inputBits)) := trace_run_add m 2448 16 _
    _ = run m 16 cfg153 := congrArg (run m 16) prefix153
    _ = cfg154 := segment154
def cfg155 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment155 : run m 16 cfg154 = cfg155 := by rfl
theorem prefix155 : run m 2480 (initial inputBits) = cfg155 := by
  calc
    run m 2480 (initial inputBits) = run m 16 (run m 2464 (initial inputBits)) := trace_run_add m 2464 16 _
    _ = run m 16 cfg154 := congrArg (run m 16) prefix154
    _ = cfg155 := segment155
def cfg156 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment156 : run m 16 cfg155 = cfg156 := by rfl
theorem prefix156 : run m 2496 (initial inputBits) = cfg156 := by
  calc
    run m 2496 (initial inputBits) = run m 16 (run m 2480 (initial inputBits)) := trace_run_add m 2480 16 _
    _ = run m 16 cfg155 := congrArg (run m 16) prefix155
    _ = cfg156 := segment156
def cfg157 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment157 : run m 16 cfg156 = cfg157 := by rfl
theorem prefix157 : run m 2512 (initial inputBits) = cfg157 := by
  calc
    run m 2512 (initial inputBits) = run m 16 (run m 2496 (initial inputBits)) := trace_run_add m 2496 16 _
    _ = run m 16 cfg156 := congrArg (run m 16) prefix156
    _ = cfg157 := segment157
def cfg158 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment158 : run m 16 cfg157 = cfg158 := by rfl
theorem prefix158 : run m 2528 (initial inputBits) = cfg158 := by
  calc
    run m 2528 (initial inputBits) = run m 16 (run m 2512 (initial inputBits)) := trace_run_add m 2512 16 _
    _ = run m 16 cfg157 := congrArg (run m 16) prefix157
    _ = cfg158 := segment158
def cfg159 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment159 : run m 16 cfg158 = cfg159 := by rfl
theorem prefix159 : run m 2544 (initial inputBits) = cfg159 := by
  calc
    run m 2544 (initial inputBits) = run m 16 (run m 2528 (initial inputBits)) := trace_run_add m 2528 16 _
    _ = run m 16 cfg158 := congrArg (run m 16) prefix158
    _ = cfg159 := segment159
def cfg160 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment160 : run m 16 cfg159 = cfg160 := by rfl
theorem prefix160 : run m 2560 (initial inputBits) = cfg160 := by
  calc
    run m 2560 (initial inputBits) = run m 16 (run m 2544 (initial inputBits)) := trace_run_add m 2544 16 _
    _ = run m 16 cfg159 := congrArg (run m 16) prefix159
    _ = cfg160 := segment160
def cfg161 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment161 : run m 16 cfg160 = cfg161 := by rfl
theorem prefix161 : run m 2576 (initial inputBits) = cfg161 := by
  calc
    run m 2576 (initial inputBits) = run m 16 (run m 2560 (initial inputBits)) := trace_run_add m 2560 16 _
    _ = run m 16 cfg160 := congrArg (run m 16) prefix160
    _ = cfg161 := segment161
def cfg162 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment162 : run m 16 cfg161 = cfg162 := by rfl
theorem prefix162 : run m 2592 (initial inputBits) = cfg162 := by
  calc
    run m 2592 (initial inputBits) = run m 16 (run m 2576 (initial inputBits)) := trace_run_add m 2576 16 _
    _ = run m 16 cfg161 := congrArg (run m 16) prefix161
    _ = cfg162 := segment162
def cfg163 : Config := ⟨6, ⟨[.one, .zero], .one, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .one], .zero, [.one]⟩⟩
theorem segment163 : run m 16 cfg162 = cfg163 := by rfl
theorem prefix163 : run m 2608 (initial inputBits) = cfg163 := by
  calc
    run m 2608 (initial inputBits) = run m 16 (run m 2592 (initial inputBits)) := trace_run_add m 2592 16 _
    _ = run m 16 cfg162 := congrArg (run m 16) prefix162
    _ = cfg163 := segment163
def cfg164 : Config := ⟨5, ⟨[.one, .zero], .zero, [.one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero, .zero, .one], .one, []⟩⟩
theorem segment164 : run m 9 cfg163 = cfg164 := by rfl
theorem prefix164 : run m 2617 (initial inputBits) = cfg164 := by
  calc
    run m 2617 (initial inputBits) = run m 9 (run m 2608 (initial inputBits)) := trace_run_add m 2608 9 _
    _ = run m 9 cfg163 := congrArg (run m 9) prefix163
    _ = cfg164 := segment164
theorem trace_match : (final m 24 1 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match, prefix164] <;> decide
#print axioms encoding_match
#print axioms trace_match
