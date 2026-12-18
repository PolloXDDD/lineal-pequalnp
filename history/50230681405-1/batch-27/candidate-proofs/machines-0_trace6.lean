import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
