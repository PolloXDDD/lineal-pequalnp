import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
