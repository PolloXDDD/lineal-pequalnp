import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨4, [
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(0, false), (1, true)], [(1, false), (1, true), (1, true)], [(1, false)], [(3, false)], [(2, false)], [(1, true), (0, false), (2, true)], [(1, true)], [], [(1, true), (0, false), (2, true)], [(1, true), (2, false), (3, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
