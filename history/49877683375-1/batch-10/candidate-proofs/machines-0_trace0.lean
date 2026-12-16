import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
