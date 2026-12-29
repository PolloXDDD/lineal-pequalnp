import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
