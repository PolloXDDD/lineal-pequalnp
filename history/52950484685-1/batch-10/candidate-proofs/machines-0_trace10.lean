import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
