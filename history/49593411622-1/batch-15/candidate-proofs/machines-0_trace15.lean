import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
