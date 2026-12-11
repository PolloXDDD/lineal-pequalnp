import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
