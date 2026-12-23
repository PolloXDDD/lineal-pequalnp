import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
