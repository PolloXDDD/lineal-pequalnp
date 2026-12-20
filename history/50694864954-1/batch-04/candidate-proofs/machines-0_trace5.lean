import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
