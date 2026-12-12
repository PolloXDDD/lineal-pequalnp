import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
