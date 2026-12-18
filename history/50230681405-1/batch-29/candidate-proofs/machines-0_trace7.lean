import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
