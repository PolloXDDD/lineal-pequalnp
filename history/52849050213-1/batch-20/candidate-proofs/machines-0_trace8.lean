import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
