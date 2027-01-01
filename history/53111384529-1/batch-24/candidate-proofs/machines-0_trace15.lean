import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
