import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
