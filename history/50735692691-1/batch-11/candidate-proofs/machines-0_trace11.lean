import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
