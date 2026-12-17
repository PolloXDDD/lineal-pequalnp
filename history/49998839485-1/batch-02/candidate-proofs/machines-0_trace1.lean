import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
