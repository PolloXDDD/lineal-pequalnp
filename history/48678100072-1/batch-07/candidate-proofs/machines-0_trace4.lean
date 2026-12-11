import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
