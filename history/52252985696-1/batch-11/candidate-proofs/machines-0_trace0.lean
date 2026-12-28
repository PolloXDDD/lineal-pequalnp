import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
