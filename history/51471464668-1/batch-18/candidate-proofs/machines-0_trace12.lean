import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
