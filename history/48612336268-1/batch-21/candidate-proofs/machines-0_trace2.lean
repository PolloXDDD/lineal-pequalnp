import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
