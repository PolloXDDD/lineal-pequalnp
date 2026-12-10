import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
