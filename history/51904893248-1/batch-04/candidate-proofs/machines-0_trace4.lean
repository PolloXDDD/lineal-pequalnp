import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
