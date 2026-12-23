import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
