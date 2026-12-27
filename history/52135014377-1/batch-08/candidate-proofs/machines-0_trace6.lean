import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
