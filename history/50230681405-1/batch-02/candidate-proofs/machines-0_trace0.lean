import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
