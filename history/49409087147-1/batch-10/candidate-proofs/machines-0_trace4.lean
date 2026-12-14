import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
