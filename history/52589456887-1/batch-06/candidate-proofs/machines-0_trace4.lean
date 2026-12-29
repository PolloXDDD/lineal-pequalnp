import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
