import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
