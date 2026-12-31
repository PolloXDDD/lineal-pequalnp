import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
