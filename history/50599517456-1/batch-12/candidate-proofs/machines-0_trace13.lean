import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
