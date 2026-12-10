import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
