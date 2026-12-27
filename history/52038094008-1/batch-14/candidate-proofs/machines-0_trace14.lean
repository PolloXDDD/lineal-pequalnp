import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
