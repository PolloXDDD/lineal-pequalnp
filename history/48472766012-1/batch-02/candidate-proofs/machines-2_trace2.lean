import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(0, true)], [(0, true), (0, true), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
