import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
