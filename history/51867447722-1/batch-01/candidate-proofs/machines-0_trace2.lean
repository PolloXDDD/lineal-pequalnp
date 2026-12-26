import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
