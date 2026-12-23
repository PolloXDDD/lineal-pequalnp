import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
