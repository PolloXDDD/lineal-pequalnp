import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
