import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
