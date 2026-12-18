import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
