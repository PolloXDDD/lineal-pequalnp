import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
