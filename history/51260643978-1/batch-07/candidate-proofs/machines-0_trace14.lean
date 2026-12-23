import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
