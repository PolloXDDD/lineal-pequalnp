import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
