import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
