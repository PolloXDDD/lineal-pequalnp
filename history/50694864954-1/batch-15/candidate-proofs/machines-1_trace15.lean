import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
