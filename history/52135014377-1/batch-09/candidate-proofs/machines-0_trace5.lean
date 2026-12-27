import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
