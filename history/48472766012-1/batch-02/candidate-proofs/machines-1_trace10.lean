import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, true)], [(1, false), (4, true)], [], [], [(0, true), (2, false), (3, false)], [(3, false)], [(5, true), (4, false)], [(0, true)], [], [(0, false), (0, false)], [(1, false), (5, false)], [(5, true)], [], [(1, true)], [], [], [(5, true)], [], [], [], [(3, true), (0, false), (2, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
