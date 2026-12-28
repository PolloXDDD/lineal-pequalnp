import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
