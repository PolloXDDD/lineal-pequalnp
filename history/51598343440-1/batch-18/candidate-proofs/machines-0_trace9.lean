import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
