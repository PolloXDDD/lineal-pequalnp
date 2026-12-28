import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
