import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
