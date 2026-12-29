import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
