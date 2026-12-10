import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
