import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
