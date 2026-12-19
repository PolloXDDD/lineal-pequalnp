import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
