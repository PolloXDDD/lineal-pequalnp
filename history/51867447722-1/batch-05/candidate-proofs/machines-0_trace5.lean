import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
