import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
