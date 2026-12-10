import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
