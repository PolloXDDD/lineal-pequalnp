import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
