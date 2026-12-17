import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
