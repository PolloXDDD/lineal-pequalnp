import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
