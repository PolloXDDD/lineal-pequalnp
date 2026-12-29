import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
