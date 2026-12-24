import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
