import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
