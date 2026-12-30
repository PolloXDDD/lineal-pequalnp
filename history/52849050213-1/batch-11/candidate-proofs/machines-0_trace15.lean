import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
