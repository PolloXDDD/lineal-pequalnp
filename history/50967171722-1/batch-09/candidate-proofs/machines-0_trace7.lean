import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
