import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
