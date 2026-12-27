import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
