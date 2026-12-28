import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
