import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
