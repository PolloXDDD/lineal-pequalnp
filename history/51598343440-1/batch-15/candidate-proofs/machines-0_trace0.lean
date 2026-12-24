import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
