import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
