import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
