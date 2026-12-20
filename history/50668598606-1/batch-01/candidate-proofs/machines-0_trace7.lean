import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
