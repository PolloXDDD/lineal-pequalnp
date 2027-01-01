import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
