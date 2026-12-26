import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
