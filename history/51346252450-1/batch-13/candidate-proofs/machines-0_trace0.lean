import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
