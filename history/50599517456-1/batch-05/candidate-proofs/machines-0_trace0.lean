import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
