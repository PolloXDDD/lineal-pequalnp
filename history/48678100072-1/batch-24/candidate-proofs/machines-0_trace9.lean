import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
