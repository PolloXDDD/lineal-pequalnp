import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
