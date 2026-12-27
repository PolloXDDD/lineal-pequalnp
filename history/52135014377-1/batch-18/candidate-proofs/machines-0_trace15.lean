import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
