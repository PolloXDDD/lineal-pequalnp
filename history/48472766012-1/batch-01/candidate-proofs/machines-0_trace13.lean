import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
