import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
