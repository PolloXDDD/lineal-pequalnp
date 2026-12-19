import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
