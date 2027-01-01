import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
