import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
