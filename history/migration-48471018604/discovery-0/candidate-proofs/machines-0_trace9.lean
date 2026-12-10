import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨2, [
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
