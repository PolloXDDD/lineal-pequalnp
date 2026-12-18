import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
