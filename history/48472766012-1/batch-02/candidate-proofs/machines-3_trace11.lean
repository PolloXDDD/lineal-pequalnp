import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(0, false), (1, true)], [(1, false), (1, true), (1, true)], [(1, false)], [(3, false)], [(2, false)], [(1, true), (0, false), (2, true)], [(1, true)], [], [(1, true), (0, false), (2, true)], [(1, true), (2, false), (3, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero] := by decide
theorem trace_match : (final m 31 16 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
