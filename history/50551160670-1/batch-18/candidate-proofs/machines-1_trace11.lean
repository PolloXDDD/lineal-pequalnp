import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
