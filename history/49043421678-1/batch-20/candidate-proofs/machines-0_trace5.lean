import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
