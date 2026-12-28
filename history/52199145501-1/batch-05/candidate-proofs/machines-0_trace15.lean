import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
