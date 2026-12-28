import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
