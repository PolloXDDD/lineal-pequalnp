import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
