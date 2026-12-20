import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
