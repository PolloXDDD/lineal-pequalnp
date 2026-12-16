import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
