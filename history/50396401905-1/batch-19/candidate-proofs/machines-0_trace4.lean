import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
