import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
