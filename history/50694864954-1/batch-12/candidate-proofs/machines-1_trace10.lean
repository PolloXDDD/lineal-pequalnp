import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
