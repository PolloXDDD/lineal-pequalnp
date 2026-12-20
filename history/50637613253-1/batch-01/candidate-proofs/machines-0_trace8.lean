import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
