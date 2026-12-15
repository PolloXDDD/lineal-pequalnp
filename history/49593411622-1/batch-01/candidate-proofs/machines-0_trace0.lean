import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
