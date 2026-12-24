import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
