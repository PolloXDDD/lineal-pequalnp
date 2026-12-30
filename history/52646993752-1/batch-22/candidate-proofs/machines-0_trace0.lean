import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
