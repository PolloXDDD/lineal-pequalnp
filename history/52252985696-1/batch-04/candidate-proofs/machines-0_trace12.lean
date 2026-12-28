import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
