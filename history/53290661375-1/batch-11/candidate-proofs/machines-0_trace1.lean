import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
