import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
