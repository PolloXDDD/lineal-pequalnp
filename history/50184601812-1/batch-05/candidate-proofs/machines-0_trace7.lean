import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
