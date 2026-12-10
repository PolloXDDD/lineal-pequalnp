import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨3, [
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(2, false)], [(2, false), (1, false), (1, true)], [(0, false)], [(4, true), (1, true)], [(3, true), (4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .zero, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .one, .one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state ≥ 2 := by decide
#print axioms encoding_match
#print axioms trace_match
