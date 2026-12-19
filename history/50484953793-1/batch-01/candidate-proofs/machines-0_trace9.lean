import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
