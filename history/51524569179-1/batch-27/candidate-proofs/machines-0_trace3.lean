import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
