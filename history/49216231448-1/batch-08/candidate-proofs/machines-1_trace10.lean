import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
