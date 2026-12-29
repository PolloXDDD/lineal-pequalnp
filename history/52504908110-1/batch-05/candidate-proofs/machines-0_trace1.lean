import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
