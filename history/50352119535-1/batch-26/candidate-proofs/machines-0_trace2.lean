import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
