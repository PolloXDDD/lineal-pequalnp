import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
