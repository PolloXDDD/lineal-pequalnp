import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
