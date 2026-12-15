import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨6, [
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨7, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨7, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨7, .zero, .zero, .stay, .left⟩,
  ⟨7, .blank, .blank, .left, .stay⟩,
  ⟨7, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨7, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨7, .one, .one, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨7, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨7, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨7, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨7, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(0, false)], [(0, false)], [], [(1, true)], [(1, false), (2, false)]]
def inputBits : List Sym := [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]
theorem encoding_match : encode f = inputBits := by decide
theorem budget_eq : 25 * (encode f).length + 23 = 973 := by decide
theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
def cfg0 : Config := ⟨2, ⟨[], .one, [.one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, []⟩⟩
theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl
def cfg1 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .one]⟩⟩
theorem segment1 : run m 16 cfg0 = cfg1 := by rfl
theorem prefix1 : run m 16 (initial inputBits) = cfg1 := by
  calc
    run m 16 (initial inputBits) = run m 16 (run m 0 (initial inputBits)) := trace_run_add m 0 16 _
    _ = run m 16 cfg0 := congrArg (run m 16) prefix0
    _ = cfg1 := segment1
def cfg2 : Config := ⟨2, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .blank, [.one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment2 : run m 16 cfg1 = cfg2 := by rfl
theorem prefix2 : run m 32 (initial inputBits) = cfg2 := by
  calc
    run m 32 (initial inputBits) = run m 16 (run m 16 (initial inputBits)) := trace_run_add m 16 16 _
    _ = run m 16 cfg1 := congrArg (run m 16) prefix1
    _ = cfg2 := segment2
def cfg3 : Config := ⟨5, ⟨[.blank, .blank, .blank], .one, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment3 : run m 16 cfg2 = cfg3 := by rfl
theorem prefix3 : run m 48 (initial inputBits) = cfg3 := by
  calc
    run m 48 (initial inputBits) = run m 16 (run m 32 (initial inputBits)) := trace_run_add m 32 16 _
    _ = run m 16 cfg2 := congrArg (run m 16) prefix2
    _ = cfg3 := segment3
def cfg4 : Config := ⟨6, ⟨[], .one, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment4 : run m 16 cfg3 = cfg4 := by rfl
theorem prefix4 : run m 64 (initial inputBits) = cfg4 := by
  calc
    run m 64 (initial inputBits) = run m 16 (run m 48 (initial inputBits)) := trace_run_add m 48 16 _
    _ = run m 16 cfg3 := congrArg (run m 16) prefix3
    _ = cfg4 := segment4
def cfg5 : Config := ⟨2, ⟨[.blank, .blank], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment5 : run m 16 cfg4 = cfg5 := by rfl
theorem prefix5 : run m 80 (initial inputBits) = cfg5 := by
  calc
    run m 80 (initial inputBits) = run m 16 (run m 64 (initial inputBits)) := trace_run_add m 64 16 _
    _ = run m 16 cfg4 := congrArg (run m 16) prefix4
    _ = cfg5 := segment5
def cfg6 : Config := ⟨4, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .one, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment6 : run m 16 cfg5 = cfg6 := by rfl
theorem prefix6 : run m 96 (initial inputBits) = cfg6 := by
  calc
    run m 96 (initial inputBits) = run m 16 (run m 80 (initial inputBits)) := trace_run_add m 80 16 _
    _ = run m 16 cfg5 := congrArg (run m 16) prefix5
    _ = cfg6 := segment6
def cfg7 : Config := ⟨5, ⟨[.blank, .blank], .zero, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment7 : run m 16 cfg6 = cfg7 := by rfl
theorem prefix7 : run m 112 (initial inputBits) = cfg7 := by
  calc
    run m 112 (initial inputBits) = run m 16 (run m 96 (initial inputBits)) := trace_run_add m 96 16 _
    _ = run m 16 cfg6 := congrArg (run m 16) prefix6
    _ = cfg7 := segment7
def cfg8 : Config := ⟨6, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment8 : run m 16 cfg7 = cfg8 := by rfl
theorem prefix8 : run m 128 (initial inputBits) = cfg8 := by
  calc
    run m 128 (initial inputBits) = run m 16 (run m 112 (initial inputBits)) := trace_run_add m 112 16 _
    _ = run m 16 cfg7 := congrArg (run m 16) prefix7
    _ = cfg8 := segment8
def cfg9 : Config := ⟨7, ⟨[.blank], .zero, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment9 : run m 16 cfg8 = cfg9 := by rfl
theorem prefix9 : run m 144 (initial inputBits) = cfg9 := by
  calc
    run m 144 (initial inputBits) = run m 16 (run m 128 (initial inputBits)) := trace_run_add m 128 16 _
    _ = run m 16 cfg8 := congrArg (run m 16) prefix8
    _ = cfg9 := segment9
def cfg10 : Config := ⟨7, ⟨[.blank, .blank], .blank, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment10 : run m 16 cfg9 = cfg10 := by rfl
theorem prefix10 : run m 160 (initial inputBits) = cfg10 := by
  calc
    run m 160 (initial inputBits) = run m 16 (run m 144 (initial inputBits)) := trace_run_add m 144 16 _
    _ = run m 16 cfg9 := congrArg (run m 16) prefix9
    _ = cfg10 := segment10
def cfg11 : Config := ⟨3, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment11 : run m 16 cfg10 = cfg11 := by rfl
theorem prefix11 : run m 176 (initial inputBits) = cfg11 := by
  calc
    run m 176 (initial inputBits) = run m 16 (run m 160 (initial inputBits)) := trace_run_add m 160 16 _
    _ = run m 16 cfg10 := congrArg (run m 16) prefix10
    _ = cfg11 := segment11
def cfg12 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment12 : run m 16 cfg11 = cfg12 := by rfl
theorem prefix12 : run m 192 (initial inputBits) = cfg12 := by
  calc
    run m 192 (initial inputBits) = run m 16 (run m 176 (initial inputBits)) := trace_run_add m 176 16 _
    _ = run m 16 cfg11 := congrArg (run m 16) prefix11
    _ = cfg12 := segment12
def cfg13 : Config := ⟨2, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .blank, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment13 : run m 16 cfg12 = cfg13 := by rfl
theorem prefix13 : run m 208 (initial inputBits) = cfg13 := by
  calc
    run m 208 (initial inputBits) = run m 16 (run m 192 (initial inputBits)) := trace_run_add m 192 16 _
    _ = run m 16 cfg12 := congrArg (run m 16) prefix12
    _ = cfg13 := segment13
def cfg14 : Config := ⟨5, ⟨[.blank, .blank, .blank], .one, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment14 : run m 16 cfg13 = cfg14 := by rfl
theorem prefix14 : run m 224 (initial inputBits) = cfg14 := by
  calc
    run m 224 (initial inputBits) = run m 16 (run m 208 (initial inputBits)) := trace_run_add m 208 16 _
    _ = run m 16 cfg13 := congrArg (run m 16) prefix13
    _ = cfg14 := segment14
def cfg15 : Config := ⟨6, ⟨[], .one, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment15 : run m 16 cfg14 = cfg15 := by rfl
theorem prefix15 : run m 240 (initial inputBits) = cfg15 := by
  calc
    run m 240 (initial inputBits) = run m 16 (run m 224 (initial inputBits)) := trace_run_add m 224 16 _
    _ = run m 16 cfg14 := congrArg (run m 16) prefix14
    _ = cfg15 := segment15
def cfg16 : Config := ⟨2, ⟨[.blank, .blank], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment16 : run m 16 cfg15 = cfg16 := by rfl
theorem prefix16 : run m 256 (initial inputBits) = cfg16 := by
  calc
    run m 256 (initial inputBits) = run m 16 (run m 240 (initial inputBits)) := trace_run_add m 240 16 _
    _ = run m 16 cfg15 := congrArg (run m 16) prefix15
    _ = cfg16 := segment16
def cfg17 : Config := ⟨4, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .one, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment17 : run m 16 cfg16 = cfg17 := by rfl
theorem prefix17 : run m 272 (initial inputBits) = cfg17 := by
  calc
    run m 272 (initial inputBits) = run m 16 (run m 256 (initial inputBits)) := trace_run_add m 256 16 _
    _ = run m 16 cfg16 := congrArg (run m 16) prefix16
    _ = cfg17 := segment17
def cfg18 : Config := ⟨5, ⟨[.blank, .blank], .zero, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment18 : run m 16 cfg17 = cfg18 := by rfl
theorem prefix18 : run m 288 (initial inputBits) = cfg18 := by
  calc
    run m 288 (initial inputBits) = run m 16 (run m 272 (initial inputBits)) := trace_run_add m 272 16 _
    _ = run m 16 cfg17 := congrArg (run m 16) prefix17
    _ = cfg18 := segment18
def cfg19 : Config := ⟨6, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment19 : run m 16 cfg18 = cfg19 := by rfl
theorem prefix19 : run m 304 (initial inputBits) = cfg19 := by
  calc
    run m 304 (initial inputBits) = run m 16 (run m 288 (initial inputBits)) := trace_run_add m 288 16 _
    _ = run m 16 cfg18 := congrArg (run m 16) prefix18
    _ = cfg19 := segment19
def cfg20 : Config := ⟨7, ⟨[.blank], .zero, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment20 : run m 16 cfg19 = cfg20 := by rfl
theorem prefix20 : run m 320 (initial inputBits) = cfg20 := by
  calc
    run m 320 (initial inputBits) = run m 16 (run m 304 (initial inputBits)) := trace_run_add m 304 16 _
    _ = run m 16 cfg19 := congrArg (run m 16) prefix19
    _ = cfg20 := segment20
def cfg21 : Config := ⟨7, ⟨[.blank, .blank], .blank, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment21 : run m 16 cfg20 = cfg21 := by rfl
theorem prefix21 : run m 336 (initial inputBits) = cfg21 := by
  calc
    run m 336 (initial inputBits) = run m 16 (run m 320 (initial inputBits)) := trace_run_add m 320 16 _
    _ = run m 16 cfg20 := congrArg (run m 16) prefix20
    _ = cfg21 := segment21
def cfg22 : Config := ⟨3, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment22 : run m 16 cfg21 = cfg22 := by rfl
theorem prefix22 : run m 352 (initial inputBits) = cfg22 := by
  calc
    run m 352 (initial inputBits) = run m 16 (run m 336 (initial inputBits)) := trace_run_add m 336 16 _
    _ = run m 16 cfg21 := congrArg (run m 16) prefix21
    _ = cfg22 := segment22
def cfg23 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment23 : run m 16 cfg22 = cfg23 := by rfl
theorem prefix23 : run m 368 (initial inputBits) = cfg23 := by
  calc
    run m 368 (initial inputBits) = run m 16 (run m 352 (initial inputBits)) := trace_run_add m 352 16 _
    _ = run m 16 cfg22 := congrArg (run m 16) prefix22
    _ = cfg23 := segment23
def cfg24 : Config := ⟨2, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .blank, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment24 : run m 16 cfg23 = cfg24 := by rfl
theorem prefix24 : run m 384 (initial inputBits) = cfg24 := by
  calc
    run m 384 (initial inputBits) = run m 16 (run m 368 (initial inputBits)) := trace_run_add m 368 16 _
    _ = run m 16 cfg23 := congrArg (run m 16) prefix23
    _ = cfg24 := segment24
def cfg25 : Config := ⟨5, ⟨[.blank, .blank, .blank], .one, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment25 : run m 16 cfg24 = cfg25 := by rfl
theorem prefix25 : run m 400 (initial inputBits) = cfg25 := by
  calc
    run m 400 (initial inputBits) = run m 16 (run m 384 (initial inputBits)) := trace_run_add m 384 16 _
    _ = run m 16 cfg24 := congrArg (run m 16) prefix24
    _ = cfg25 := segment25
def cfg26 : Config := ⟨6, ⟨[], .one, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment26 : run m 16 cfg25 = cfg26 := by rfl
theorem prefix26 : run m 416 (initial inputBits) = cfg26 := by
  calc
    run m 416 (initial inputBits) = run m 16 (run m 400 (initial inputBits)) := trace_run_add m 400 16 _
    _ = run m 16 cfg25 := congrArg (run m 16) prefix25
    _ = cfg26 := segment26
def cfg27 : Config := ⟨2, ⟨[.blank, .blank], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment27 : run m 16 cfg26 = cfg27 := by rfl
theorem prefix27 : run m 432 (initial inputBits) = cfg27 := by
  calc
    run m 432 (initial inputBits) = run m 16 (run m 416 (initial inputBits)) := trace_run_add m 416 16 _
    _ = run m 16 cfg26 := congrArg (run m 16) prefix26
    _ = cfg27 := segment27
def cfg28 : Config := ⟨4, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .one, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment28 : run m 16 cfg27 = cfg28 := by rfl
theorem prefix28 : run m 448 (initial inputBits) = cfg28 := by
  calc
    run m 448 (initial inputBits) = run m 16 (run m 432 (initial inputBits)) := trace_run_add m 432 16 _
    _ = run m 16 cfg27 := congrArg (run m 16) prefix27
    _ = cfg28 := segment28
def cfg29 : Config := ⟨5, ⟨[.blank, .blank], .zero, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment29 : run m 16 cfg28 = cfg29 := by rfl
theorem prefix29 : run m 464 (initial inputBits) = cfg29 := by
  calc
    run m 464 (initial inputBits) = run m 16 (run m 448 (initial inputBits)) := trace_run_add m 448 16 _
    _ = run m 16 cfg28 := congrArg (run m 16) prefix28
    _ = cfg29 := segment29
def cfg30 : Config := ⟨6, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment30 : run m 16 cfg29 = cfg30 := by rfl
theorem prefix30 : run m 480 (initial inputBits) = cfg30 := by
  calc
    run m 480 (initial inputBits) = run m 16 (run m 464 (initial inputBits)) := trace_run_add m 464 16 _
    _ = run m 16 cfg29 := congrArg (run m 16) prefix29
    _ = cfg30 := segment30
def cfg31 : Config := ⟨7, ⟨[.blank], .zero, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment31 : run m 16 cfg30 = cfg31 := by rfl
theorem prefix31 : run m 496 (initial inputBits) = cfg31 := by
  calc
    run m 496 (initial inputBits) = run m 16 (run m 480 (initial inputBits)) := trace_run_add m 480 16 _
    _ = run m 16 cfg30 := congrArg (run m 16) prefix30
    _ = cfg31 := segment31
def cfg32 : Config := ⟨7, ⟨[.blank, .blank], .blank, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment32 : run m 16 cfg31 = cfg32 := by rfl
theorem prefix32 : run m 512 (initial inputBits) = cfg32 := by
  calc
    run m 512 (initial inputBits) = run m 16 (run m 496 (initial inputBits)) := trace_run_add m 496 16 _
    _ = run m 16 cfg31 := congrArg (run m 16) prefix31
    _ = cfg32 := segment32
def cfg33 : Config := ⟨3, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment33 : run m 16 cfg32 = cfg33 := by rfl
theorem prefix33 : run m 528 (initial inputBits) = cfg33 := by
  calc
    run m 528 (initial inputBits) = run m 16 (run m 512 (initial inputBits)) := trace_run_add m 512 16 _
    _ = run m 16 cfg32 := congrArg (run m 16) prefix32
    _ = cfg33 := segment33
def cfg34 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment34 : run m 16 cfg33 = cfg34 := by rfl
theorem prefix34 : run m 544 (initial inputBits) = cfg34 := by
  calc
    run m 544 (initial inputBits) = run m 16 (run m 528 (initial inputBits)) := trace_run_add m 528 16 _
    _ = run m 16 cfg33 := congrArg (run m 16) prefix33
    _ = cfg34 := segment34
def cfg35 : Config := ⟨2, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .blank, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment35 : run m 16 cfg34 = cfg35 := by rfl
theorem prefix35 : run m 560 (initial inputBits) = cfg35 := by
  calc
    run m 560 (initial inputBits) = run m 16 (run m 544 (initial inputBits)) := trace_run_add m 544 16 _
    _ = run m 16 cfg34 := congrArg (run m 16) prefix34
    _ = cfg35 := segment35
def cfg36 : Config := ⟨5, ⟨[.blank, .blank, .blank], .one, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment36 : run m 16 cfg35 = cfg36 := by rfl
theorem prefix36 : run m 576 (initial inputBits) = cfg36 := by
  calc
    run m 576 (initial inputBits) = run m 16 (run m 560 (initial inputBits)) := trace_run_add m 560 16 _
    _ = run m 16 cfg35 := congrArg (run m 16) prefix35
    _ = cfg36 := segment36
def cfg37 : Config := ⟨6, ⟨[], .one, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment37 : run m 16 cfg36 = cfg37 := by rfl
theorem prefix37 : run m 592 (initial inputBits) = cfg37 := by
  calc
    run m 592 (initial inputBits) = run m 16 (run m 576 (initial inputBits)) := trace_run_add m 576 16 _
    _ = run m 16 cfg36 := congrArg (run m 16) prefix36
    _ = cfg37 := segment37
def cfg38 : Config := ⟨2, ⟨[.blank, .blank], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment38 : run m 16 cfg37 = cfg38 := by rfl
theorem prefix38 : run m 608 (initial inputBits) = cfg38 := by
  calc
    run m 608 (initial inputBits) = run m 16 (run m 592 (initial inputBits)) := trace_run_add m 592 16 _
    _ = run m 16 cfg37 := congrArg (run m 16) prefix37
    _ = cfg38 := segment38
def cfg39 : Config := ⟨4, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .one, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment39 : run m 16 cfg38 = cfg39 := by rfl
theorem prefix39 : run m 624 (initial inputBits) = cfg39 := by
  calc
    run m 624 (initial inputBits) = run m 16 (run m 608 (initial inputBits)) := trace_run_add m 608 16 _
    _ = run m 16 cfg38 := congrArg (run m 16) prefix38
    _ = cfg39 := segment39
def cfg40 : Config := ⟨5, ⟨[.blank, .blank], .zero, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment40 : run m 16 cfg39 = cfg40 := by rfl
theorem prefix40 : run m 640 (initial inputBits) = cfg40 := by
  calc
    run m 640 (initial inputBits) = run m 16 (run m 624 (initial inputBits)) := trace_run_add m 624 16 _
    _ = run m 16 cfg39 := congrArg (run m 16) prefix39
    _ = cfg40 := segment40
def cfg41 : Config := ⟨6, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment41 : run m 16 cfg40 = cfg41 := by rfl
theorem prefix41 : run m 656 (initial inputBits) = cfg41 := by
  calc
    run m 656 (initial inputBits) = run m 16 (run m 640 (initial inputBits)) := trace_run_add m 640 16 _
    _ = run m 16 cfg40 := congrArg (run m 16) prefix40
    _ = cfg41 := segment41
def cfg42 : Config := ⟨7, ⟨[.blank], .zero, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment42 : run m 16 cfg41 = cfg42 := by rfl
theorem prefix42 : run m 672 (initial inputBits) = cfg42 := by
  calc
    run m 672 (initial inputBits) = run m 16 (run m 656 (initial inputBits)) := trace_run_add m 656 16 _
    _ = run m 16 cfg41 := congrArg (run m 16) prefix41
    _ = cfg42 := segment42
def cfg43 : Config := ⟨7, ⟨[.blank, .blank], .blank, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment43 : run m 16 cfg42 = cfg43 := by rfl
theorem prefix43 : run m 688 (initial inputBits) = cfg43 := by
  calc
    run m 688 (initial inputBits) = run m 16 (run m 672 (initial inputBits)) := trace_run_add m 672 16 _
    _ = run m 16 cfg42 := congrArg (run m 16) prefix42
    _ = cfg43 := segment43
def cfg44 : Config := ⟨3, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment44 : run m 16 cfg43 = cfg44 := by rfl
theorem prefix44 : run m 704 (initial inputBits) = cfg44 := by
  calc
    run m 704 (initial inputBits) = run m 16 (run m 688 (initial inputBits)) := trace_run_add m 688 16 _
    _ = run m 16 cfg43 := congrArg (run m 16) prefix43
    _ = cfg44 := segment44
def cfg45 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment45 : run m 16 cfg44 = cfg45 := by rfl
theorem prefix45 : run m 720 (initial inputBits) = cfg45 := by
  calc
    run m 720 (initial inputBits) = run m 16 (run m 704 (initial inputBits)) := trace_run_add m 704 16 _
    _ = run m 16 cfg44 := congrArg (run m 16) prefix44
    _ = cfg45 := segment45
def cfg46 : Config := ⟨2, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .blank, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment46 : run m 16 cfg45 = cfg46 := by rfl
theorem prefix46 : run m 736 (initial inputBits) = cfg46 := by
  calc
    run m 736 (initial inputBits) = run m 16 (run m 720 (initial inputBits)) := trace_run_add m 720 16 _
    _ = run m 16 cfg45 := congrArg (run m 16) prefix45
    _ = cfg46 := segment46
def cfg47 : Config := ⟨5, ⟨[.blank, .blank, .blank], .one, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment47 : run m 16 cfg46 = cfg47 := by rfl
theorem prefix47 : run m 752 (initial inputBits) = cfg47 := by
  calc
    run m 752 (initial inputBits) = run m 16 (run m 736 (initial inputBits)) := trace_run_add m 736 16 _
    _ = run m 16 cfg46 := congrArg (run m 16) prefix46
    _ = cfg47 := segment47
def cfg48 : Config := ⟨6, ⟨[], .one, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment48 : run m 16 cfg47 = cfg48 := by rfl
theorem prefix48 : run m 768 (initial inputBits) = cfg48 := by
  calc
    run m 768 (initial inputBits) = run m 16 (run m 752 (initial inputBits)) := trace_run_add m 752 16 _
    _ = run m 16 cfg47 := congrArg (run m 16) prefix47
    _ = cfg48 := segment48
def cfg49 : Config := ⟨2, ⟨[.blank, .blank], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment49 : run m 16 cfg48 = cfg49 := by rfl
theorem prefix49 : run m 784 (initial inputBits) = cfg49 := by
  calc
    run m 784 (initial inputBits) = run m 16 (run m 768 (initial inputBits)) := trace_run_add m 768 16 _
    _ = run m 16 cfg48 := congrArg (run m 16) prefix48
    _ = cfg49 := segment49
def cfg50 : Config := ⟨4, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .one, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment50 : run m 16 cfg49 = cfg50 := by rfl
theorem prefix50 : run m 800 (initial inputBits) = cfg50 := by
  calc
    run m 800 (initial inputBits) = run m 16 (run m 784 (initial inputBits)) := trace_run_add m 784 16 _
    _ = run m 16 cfg49 := congrArg (run m 16) prefix49
    _ = cfg50 := segment50
def cfg51 : Config := ⟨5, ⟨[.blank, .blank], .zero, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment51 : run m 16 cfg50 = cfg51 := by rfl
theorem prefix51 : run m 816 (initial inputBits) = cfg51 := by
  calc
    run m 816 (initial inputBits) = run m 16 (run m 800 (initial inputBits)) := trace_run_add m 800 16 _
    _ = run m 16 cfg50 := congrArg (run m 16) prefix50
    _ = cfg51 := segment51
def cfg52 : Config := ⟨6, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment52 : run m 16 cfg51 = cfg52 := by rfl
theorem prefix52 : run m 832 (initial inputBits) = cfg52 := by
  calc
    run m 832 (initial inputBits) = run m 16 (run m 816 (initial inputBits)) := trace_run_add m 816 16 _
    _ = run m 16 cfg51 := congrArg (run m 16) prefix51
    _ = cfg52 := segment52
def cfg53 : Config := ⟨7, ⟨[.blank], .zero, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment53 : run m 16 cfg52 = cfg53 := by rfl
theorem prefix53 : run m 848 (initial inputBits) = cfg53 := by
  calc
    run m 848 (initial inputBits) = run m 16 (run m 832 (initial inputBits)) := trace_run_add m 832 16 _
    _ = run m 16 cfg52 := congrArg (run m 16) prefix52
    _ = cfg53 := segment53
def cfg54 : Config := ⟨7, ⟨[.blank, .blank], .blank, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment54 : run m 16 cfg53 = cfg54 := by rfl
theorem prefix54 : run m 864 (initial inputBits) = cfg54 := by
  calc
    run m 864 (initial inputBits) = run m 16 (run m 848 (initial inputBits)) := trace_run_add m 848 16 _
    _ = run m 16 cfg53 := congrArg (run m 16) prefix53
    _ = cfg54 := segment54
def cfg55 : Config := ⟨3, ⟨[.blank], .blank, [.zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment55 : run m 16 cfg54 = cfg55 := by rfl
theorem prefix55 : run m 880 (initial inputBits) = cfg55 := by
  calc
    run m 880 (initial inputBits) = run m 16 (run m 864 (initial inputBits)) := trace_run_add m 864 16 _
    _ = run m 16 cfg54 := congrArg (run m 16) prefix54
    _ = cfg55 := segment55
def cfg56 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment56 : run m 16 cfg55 = cfg56 := by rfl
theorem prefix56 : run m 896 (initial inputBits) = cfg56 := by
  calc
    run m 896 (initial inputBits) = run m 16 (run m 880 (initial inputBits)) := trace_run_add m 880 16 _
    _ = run m 16 cfg55 := congrArg (run m 16) prefix55
    _ = cfg56 := segment56
def cfg57 : Config := ⟨2, ⟨[], .blank, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .blank, [.one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment57 : run m 16 cfg56 = cfg57 := by rfl
theorem prefix57 : run m 912 (initial inputBits) = cfg57 := by
  calc
    run m 912 (initial inputBits) = run m 16 (run m 896 (initial inputBits)) := trace_run_add m 896 16 _
    _ = run m 16 cfg56 := congrArg (run m 16) prefix56
    _ = cfg57 := segment57
def cfg58 : Config := ⟨5, ⟨[.blank, .blank, .blank], .one, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank], .one, [.zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment58 : run m 16 cfg57 = cfg58 := by rfl
theorem prefix58 : run m 928 (initial inputBits) = cfg58 := by
  calc
    run m 928 (initial inputBits) = run m 16 (run m 912 (initial inputBits)) := trace_run_add m 912 16 _
    _ = run m 16 cfg57 := congrArg (run m 16) prefix57
    _ = cfg58 := segment58
def cfg59 : Config := ⟨6, ⟨[], .one, [.blank, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.blank, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment59 : run m 16 cfg58 = cfg59 := by rfl
theorem prefix59 : run m 944 (initial inputBits) = cfg59 := by
  calc
    run m 944 (initial inputBits) = run m 16 (run m 928 (initial inputBits)) := trace_run_add m 928 16 _
    _ = run m 16 cfg58 := congrArg (run m 16) prefix58
    _ = cfg59 := segment59
def cfg60 : Config := ⟨2, ⟨[.blank, .blank], .one, [.one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[], .blank, [.one, .zero, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment60 : run m 16 cfg59 = cfg60 := by rfl
theorem prefix60 : run m 960 (initial inputBits) = cfg60 := by
  calc
    run m 960 (initial inputBits) = run m 16 (run m 944 (initial inputBits)) := trace_run_add m 944 16 _
    _ = run m 16 cfg59 := congrArg (run m 16) prefix59
    _ = cfg60 := segment60
def cfg61 : Config := ⟨5, ⟨[.blank, .blank, .blank], .blank, [.zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero]⟩, ⟨[.one, .blank], .zero, [.blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .blank, .one, .one]⟩⟩
theorem segment61 : run m 13 cfg60 = cfg61 := by rfl
theorem prefix61 : run m 973 (initial inputBits) = cfg61 := by
  calc
    run m 973 (initial inputBits) = run m 13 (run m 960 (initial inputBits)) := trace_run_add m 960 13 _
    _ = run m 13 cfg60 := congrArg (run m 13) prefix60
    _ = cfg61 := segment61
theorem trace_match : (final m 25 23 f).state ≥ 2 := by
  unfold final
  rw [budget_eq, encoding_match, prefix61] <;> decide
#print axioms encoding_match
#print axioms trace_match
