import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨1, [
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
