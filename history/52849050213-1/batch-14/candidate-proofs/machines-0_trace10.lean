import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
