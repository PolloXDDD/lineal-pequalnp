import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
