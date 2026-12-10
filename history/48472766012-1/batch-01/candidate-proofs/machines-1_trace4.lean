import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(1, false), (0, false), (0, false)], [(0, true), (1, false), (2, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
