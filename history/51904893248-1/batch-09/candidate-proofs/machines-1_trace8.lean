import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
