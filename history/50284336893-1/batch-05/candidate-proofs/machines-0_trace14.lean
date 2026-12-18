import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
