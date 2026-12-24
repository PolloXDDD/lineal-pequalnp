import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
