import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
