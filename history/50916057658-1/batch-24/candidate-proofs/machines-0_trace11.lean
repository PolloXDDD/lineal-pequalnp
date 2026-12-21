import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
