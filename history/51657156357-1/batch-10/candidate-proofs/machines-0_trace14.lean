import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
