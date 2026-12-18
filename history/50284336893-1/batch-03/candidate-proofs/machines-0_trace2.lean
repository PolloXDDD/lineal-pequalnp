import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
