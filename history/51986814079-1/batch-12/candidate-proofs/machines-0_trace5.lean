import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
