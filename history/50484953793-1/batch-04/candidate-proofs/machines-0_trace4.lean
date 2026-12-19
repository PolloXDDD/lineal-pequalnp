import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
