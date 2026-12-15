import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
