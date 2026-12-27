import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
