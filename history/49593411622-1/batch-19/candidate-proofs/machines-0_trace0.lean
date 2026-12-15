import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
