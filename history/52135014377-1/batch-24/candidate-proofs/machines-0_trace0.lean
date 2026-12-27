import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
