import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
