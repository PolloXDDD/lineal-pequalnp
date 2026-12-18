import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
