import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
