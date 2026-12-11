import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
