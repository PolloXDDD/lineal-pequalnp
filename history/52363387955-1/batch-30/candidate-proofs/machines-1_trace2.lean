import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
