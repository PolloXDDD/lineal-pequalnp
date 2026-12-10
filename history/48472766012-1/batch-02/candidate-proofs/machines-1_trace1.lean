import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false), (6, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
