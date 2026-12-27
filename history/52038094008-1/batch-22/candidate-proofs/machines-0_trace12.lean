import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
