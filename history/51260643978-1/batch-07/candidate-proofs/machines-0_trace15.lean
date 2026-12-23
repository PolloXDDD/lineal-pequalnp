import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
