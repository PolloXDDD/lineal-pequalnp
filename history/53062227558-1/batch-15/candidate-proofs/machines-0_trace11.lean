import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
