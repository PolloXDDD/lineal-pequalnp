import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
