import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
