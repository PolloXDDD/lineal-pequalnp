import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
