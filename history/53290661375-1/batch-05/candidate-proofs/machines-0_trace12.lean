import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
