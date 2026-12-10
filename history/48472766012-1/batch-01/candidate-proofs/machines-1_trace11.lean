import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(1, false), (0, false), (0, false)], [(0, true), (1, false), (2, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
