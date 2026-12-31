import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
