import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨1, [
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 3 17 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
