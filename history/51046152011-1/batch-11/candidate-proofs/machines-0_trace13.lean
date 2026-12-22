import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
