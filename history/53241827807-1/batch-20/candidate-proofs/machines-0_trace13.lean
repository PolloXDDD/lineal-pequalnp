import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
