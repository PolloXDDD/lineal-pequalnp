import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
