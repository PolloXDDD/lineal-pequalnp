import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
