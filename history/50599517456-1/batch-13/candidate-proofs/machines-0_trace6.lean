import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
