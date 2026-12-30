import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
