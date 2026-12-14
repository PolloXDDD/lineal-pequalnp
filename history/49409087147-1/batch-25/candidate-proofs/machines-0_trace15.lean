import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
