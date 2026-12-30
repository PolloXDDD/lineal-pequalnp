import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
