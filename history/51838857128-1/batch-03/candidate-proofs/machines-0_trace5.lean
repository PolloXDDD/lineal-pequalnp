import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
