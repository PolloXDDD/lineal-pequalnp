import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
