import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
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
def f : Formula := [[(0, false)], [(0, false), (0, true)], [(0, true), (2, false)], [(3, false)], [(3, false), (0, true), (1, false)], [(2, true), (1, true), (1, true)], [(0, false), (0, false), (0, true)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 24 * (encode f).length + 1 = 2353 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨6, ⟨[.blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨6, ⟨[.one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .zero, [.one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨6, ⟨[.blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .one, [.one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨6, ⟨[.blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .one, [.zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨6, ⟨[.one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨6, ⟨[.zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨6, ⟨[.zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨6, ⟨[.zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨6, ⟨[.one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨6, ⟨[.zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .zero, [.one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨6, ⟨[.one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .zero, [.one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨6, ⟨[.one, .zero, .blank, .zero, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def cfg13 : Config := ⟨6, ⟨[.blank, .one, .zero, .blank, .zero, .blank, .one, .zero, .blank, .zero, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment13 : run m 16 cfg12 = cfg13 := by rfl
theorem prefix13 : run m 208 (initial inputBits) = cfg13 := by
  calc
    run m 208 (initial inputBits) = run m 16 (run m 192 (initial inputBits)) := trace_run_add m 192 16 _
    _ = run m 16 cfg12 := congrArg (run m 16) prefix12
    _ = cfg13 := segment13
def cfg14 : Config := ⟨6, ⟨[.one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .one, .zero, .blank, .zero, .blank, .one, .zero, .blank, .zero, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .zero, [.zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero]⟩, ⟨[.zero], .zero, [.one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment14 : run m 16 cfg13 = cfg14 := by rfl
theorem prefix14 : run m 224 (initial inputBits) = cfg14 := by
  calc
    run m 224 (initial inputBits) = run m 16 (run m 208 (initial inputBits)) := trace_run_add m 208 16 _
    _ = run m 16 cfg13 := congrArg (run m 16) prefix13
    _ = cfg14 := segment14
def cfg15 : Config := ⟨6, ⟨[.blank, .one, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .one, .zero, .blank, .zero, .blank, .one, .zero, .blank, .zero, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .one, [.one, .zero, .zero, .zero, .zero]⟩, ⟨[], .blank, [.zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment15 : run m 16 cfg14 = cfg15 := by rfl
theorem prefix15 : run m 240 (initial inputBits) = cfg15 := by
  calc
    run m 240 (initial inputBits) = run m 16 (run m 224 (initial inputBits)) := trace_run_add m 224 16 _
    _ = run m 16 cfg14 := congrArg (run m 16) prefix14
    _ = cfg15 := segment15
def cfg16 : Config := ⟨3, ⟨[.blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .one, .zero, .blank, .zero, .blank, .one, .zero, .blank, .zero, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .blank, [.blank, .zero]⟩, ⟨[.zero, .one], .one, [.zero, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment16 : run m 16 cfg15 = cfg16 := by rfl
theorem prefix16 : run m 256 (initial inputBits) = cfg16 := by
  calc
    run m 256 (initial inputBits) = run m 16 (run m 240 (initial inputBits)) := trace_run_add m 240 16 _
    _ = run m 16 cfg15 := congrArg (run m 16) prefix15
    _ = cfg16 := segment16
def cfg17 : Config := ⟨0, ⟨[.blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .one, .zero, .blank, .zero, .blank, .one, .zero, .blank, .zero, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .one, .zero, .blank, .blank, .one, .one, .zero, .blank, .zero, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .zero, .blank, .blank, .one, .one, .zero, .blank, .one, .zero, .blank, .blank, .blank, .zero, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .one, .one, .zero, .blank, .blank, .zero, .blank, .blank, .blank, .blank, .zero, .blank, .zero], .blank, [.zero, .one, .blank, .zero]⟩, ⟨[.one, .one], .blank, [.zero, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .blank, .blank, .one, .zero, .one, .blank, .blank, .one, .zero, .one, .zero, .one, .zero, .one, .blank, .blank, .one, .zero, .one]⟩⟩
theorem segment17 : run m 16 cfg16 = cfg17 := by rfl
theorem prefix17 : run m 272 (initial inputBits) = cfg17 := by
  calc
    run m 272 (initial inputBits) = run m 16 (run m 256 (initial inputBits)) := trace_run_add m 256 16 _
    _ = run m 16 cfg16 := congrArg (run m 16) prefix16
    _ = cfg17 := segment17
theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
theorem full_prefix : run m 2353 (initial inputBits) = cfg17 := by
  calc
    run m 2353 (initial inputBits) = run m 2081 (run m 272 (initial inputBits)) := trace_run_add m 272 2081 _
    _ = run m 2081 cfg17 := congrArg (run m 2081) prefix17
    _ = cfg17 := trace_stable m cfg17 (by decide) 2081
theorem trace_match : (final m 24 1 f).state = 0 := by
  unfold final
  rw [budget_eq, encoding_match, full_prefix] <;> decide
#print axioms encoding_match
#print axioms trace_match
