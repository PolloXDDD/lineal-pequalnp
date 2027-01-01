import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
