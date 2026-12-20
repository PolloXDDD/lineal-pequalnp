import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
