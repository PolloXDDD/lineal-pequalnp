import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
