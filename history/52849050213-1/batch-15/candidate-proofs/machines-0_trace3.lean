import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
