import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(0, false)], [(0, false), (0, true)], [(0, true), (2, false)], [(3, false)], [(3, false), (0, true), (1, false)], [(2, true), (1, true), (1, true)], [(0, false), (0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .zero, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .zero, .one, .zero, .one, .zero, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .zero, .one, .zero, .zero, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 1 0 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
