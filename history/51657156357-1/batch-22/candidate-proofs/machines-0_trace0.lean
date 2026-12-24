import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
