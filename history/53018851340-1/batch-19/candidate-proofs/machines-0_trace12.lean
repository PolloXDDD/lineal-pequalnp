import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨2, [
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
