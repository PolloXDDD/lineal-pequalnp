import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
