import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
