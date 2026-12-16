import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
