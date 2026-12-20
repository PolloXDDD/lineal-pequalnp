import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
