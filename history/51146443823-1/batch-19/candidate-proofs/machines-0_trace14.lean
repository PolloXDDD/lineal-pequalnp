import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
