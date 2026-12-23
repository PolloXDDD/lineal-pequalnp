import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
