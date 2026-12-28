import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
