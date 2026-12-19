import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
