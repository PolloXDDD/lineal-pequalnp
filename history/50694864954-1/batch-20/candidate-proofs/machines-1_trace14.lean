import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
