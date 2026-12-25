import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
