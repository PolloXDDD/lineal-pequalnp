import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
