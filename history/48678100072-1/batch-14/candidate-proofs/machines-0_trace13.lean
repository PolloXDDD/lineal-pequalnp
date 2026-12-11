import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
