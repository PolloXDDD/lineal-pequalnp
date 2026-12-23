import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
