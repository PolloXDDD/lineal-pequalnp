import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
