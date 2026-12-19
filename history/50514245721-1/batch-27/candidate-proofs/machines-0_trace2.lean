import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
