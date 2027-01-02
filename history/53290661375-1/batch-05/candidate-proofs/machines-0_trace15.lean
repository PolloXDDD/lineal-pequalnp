import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
