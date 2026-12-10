import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
