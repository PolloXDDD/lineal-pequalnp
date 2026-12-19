import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
