import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
