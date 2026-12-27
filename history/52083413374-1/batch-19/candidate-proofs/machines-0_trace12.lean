import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
