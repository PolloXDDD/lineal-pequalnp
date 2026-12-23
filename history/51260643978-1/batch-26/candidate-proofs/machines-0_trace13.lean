import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
