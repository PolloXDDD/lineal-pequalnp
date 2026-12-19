import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
