import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
