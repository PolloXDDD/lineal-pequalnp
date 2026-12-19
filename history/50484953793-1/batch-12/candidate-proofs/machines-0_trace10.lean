import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
