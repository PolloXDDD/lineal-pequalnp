import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
