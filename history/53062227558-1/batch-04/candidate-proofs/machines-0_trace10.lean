import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
