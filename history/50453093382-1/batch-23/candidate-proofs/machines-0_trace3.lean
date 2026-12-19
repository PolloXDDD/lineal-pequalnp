import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
