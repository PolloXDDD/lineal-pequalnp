import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
