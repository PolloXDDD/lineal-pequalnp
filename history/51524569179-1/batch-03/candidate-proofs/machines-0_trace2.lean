import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
