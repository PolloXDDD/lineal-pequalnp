import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
