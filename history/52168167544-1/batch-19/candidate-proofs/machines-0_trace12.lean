import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
