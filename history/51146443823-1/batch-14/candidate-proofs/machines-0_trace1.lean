import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
