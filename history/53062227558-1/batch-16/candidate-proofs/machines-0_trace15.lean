import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
