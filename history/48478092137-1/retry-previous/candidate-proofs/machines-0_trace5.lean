import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨1, [
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
