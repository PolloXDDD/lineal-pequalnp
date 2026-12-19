import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
