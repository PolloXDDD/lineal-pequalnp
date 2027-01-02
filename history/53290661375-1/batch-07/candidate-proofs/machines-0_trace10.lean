import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
