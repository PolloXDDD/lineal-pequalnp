import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
