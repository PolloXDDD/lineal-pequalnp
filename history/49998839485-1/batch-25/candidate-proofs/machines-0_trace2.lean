import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
