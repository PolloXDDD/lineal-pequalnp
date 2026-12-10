import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨1, [
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
