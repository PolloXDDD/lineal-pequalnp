import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
