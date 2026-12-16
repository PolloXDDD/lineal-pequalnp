import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
