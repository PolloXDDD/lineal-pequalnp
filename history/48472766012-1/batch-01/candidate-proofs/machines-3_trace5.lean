import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 9 30 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
