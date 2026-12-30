import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
