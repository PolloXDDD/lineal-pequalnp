import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
