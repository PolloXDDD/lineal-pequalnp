import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨3, [
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(0, false), (1, true)], [(1, false), (1, true), (1, true)], [(1, false)], [(3, false)], [(2, false)], [(1, true), (0, false), (2, true)], [(1, true)], [], [(1, true), (0, false), (2, true)], [(1, true), (2, false), (3, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
