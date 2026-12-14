import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
