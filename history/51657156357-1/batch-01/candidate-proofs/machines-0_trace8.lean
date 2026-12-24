import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
