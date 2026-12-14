import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
