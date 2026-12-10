import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨4, [
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(0, false), (1, true)], [(1, false), (1, true), (1, true)], [(1, false)], [(3, false)], [(2, false)], [(1, true), (0, false), (2, true)], [(1, true)], [], [(1, true), (0, false), (2, true)], [(1, true), (2, false), (3, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
