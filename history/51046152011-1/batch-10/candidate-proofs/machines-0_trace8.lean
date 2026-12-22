import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
