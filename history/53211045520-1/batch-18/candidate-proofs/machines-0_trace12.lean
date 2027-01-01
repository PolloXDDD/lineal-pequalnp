import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
