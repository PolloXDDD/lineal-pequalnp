import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
