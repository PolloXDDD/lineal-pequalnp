import Omega.Machine
open Omega
set_option maxHeartbeats 6400000
set_option maxRecDepth 16384
def m : Machine := ⟨3, [
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(0, true), (0, false)], [(0, true), (0, true), (0, true)], [(0, false)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
