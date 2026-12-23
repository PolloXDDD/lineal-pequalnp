import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
