import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
