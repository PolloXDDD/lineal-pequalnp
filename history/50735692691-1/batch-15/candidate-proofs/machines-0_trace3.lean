import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
