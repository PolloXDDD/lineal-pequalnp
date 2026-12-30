import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
