import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
