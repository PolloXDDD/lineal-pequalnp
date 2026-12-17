import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
