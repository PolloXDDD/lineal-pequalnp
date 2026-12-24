import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
