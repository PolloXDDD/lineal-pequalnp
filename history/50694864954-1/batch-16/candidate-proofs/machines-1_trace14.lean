import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
