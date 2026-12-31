import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(0, false), (0, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .zero, .zero, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
