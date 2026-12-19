import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
