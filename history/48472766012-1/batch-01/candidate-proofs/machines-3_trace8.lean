import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
