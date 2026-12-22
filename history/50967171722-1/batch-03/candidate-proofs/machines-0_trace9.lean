import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
