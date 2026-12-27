import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
