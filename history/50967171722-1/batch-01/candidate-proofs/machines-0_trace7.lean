import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
