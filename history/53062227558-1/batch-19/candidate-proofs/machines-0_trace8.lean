import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
