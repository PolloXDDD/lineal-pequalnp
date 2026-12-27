import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
