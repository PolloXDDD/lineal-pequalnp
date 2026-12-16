import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
