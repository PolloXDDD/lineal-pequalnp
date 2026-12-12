import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
