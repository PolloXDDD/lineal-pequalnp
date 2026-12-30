import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
