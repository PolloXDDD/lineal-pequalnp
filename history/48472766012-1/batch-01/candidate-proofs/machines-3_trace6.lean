import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨1, [
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 18 32 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
