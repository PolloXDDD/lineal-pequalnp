import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
