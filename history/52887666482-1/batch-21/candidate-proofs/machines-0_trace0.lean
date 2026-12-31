import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
