import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
