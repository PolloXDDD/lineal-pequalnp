import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
