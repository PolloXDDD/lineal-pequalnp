import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
