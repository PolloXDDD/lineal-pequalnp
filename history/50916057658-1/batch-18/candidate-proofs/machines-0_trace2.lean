import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
