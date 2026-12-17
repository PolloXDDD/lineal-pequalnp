import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
