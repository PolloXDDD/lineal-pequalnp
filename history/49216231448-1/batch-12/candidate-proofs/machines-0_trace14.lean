import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
