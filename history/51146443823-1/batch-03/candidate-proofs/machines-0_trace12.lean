import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
