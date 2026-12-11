import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
