import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
