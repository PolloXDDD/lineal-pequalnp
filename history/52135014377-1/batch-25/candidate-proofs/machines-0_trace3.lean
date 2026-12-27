import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
