import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
