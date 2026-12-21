import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
