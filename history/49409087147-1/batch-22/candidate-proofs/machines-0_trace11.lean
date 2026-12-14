import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
