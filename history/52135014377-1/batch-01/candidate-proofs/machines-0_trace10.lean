import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
