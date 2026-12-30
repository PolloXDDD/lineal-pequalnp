import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
