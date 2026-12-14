import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
