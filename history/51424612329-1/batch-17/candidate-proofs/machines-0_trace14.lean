import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
