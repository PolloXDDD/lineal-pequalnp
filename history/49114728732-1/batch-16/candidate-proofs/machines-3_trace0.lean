import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(0, false)], [(0, false), (0, true)], [(0, true), (2, false)], [(3, false)], [(3, false), (0, true), (1, false)], [(2, true), (1, true), (1, true)], [(0, false), (0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 1 27 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
