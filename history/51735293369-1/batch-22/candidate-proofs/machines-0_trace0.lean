import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
