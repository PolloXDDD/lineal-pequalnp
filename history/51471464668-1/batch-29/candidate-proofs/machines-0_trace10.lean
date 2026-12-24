import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
