import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
