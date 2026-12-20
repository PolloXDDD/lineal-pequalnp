import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
