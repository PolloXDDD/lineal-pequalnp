import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
