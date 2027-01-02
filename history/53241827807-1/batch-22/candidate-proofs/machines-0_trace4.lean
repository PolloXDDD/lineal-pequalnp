import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
