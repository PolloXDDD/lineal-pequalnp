import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
