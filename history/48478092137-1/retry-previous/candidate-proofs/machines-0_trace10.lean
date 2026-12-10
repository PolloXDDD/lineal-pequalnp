import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨1, [
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
