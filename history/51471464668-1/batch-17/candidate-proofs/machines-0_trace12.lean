import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
