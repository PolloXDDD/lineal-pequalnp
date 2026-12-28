import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
