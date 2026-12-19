import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
