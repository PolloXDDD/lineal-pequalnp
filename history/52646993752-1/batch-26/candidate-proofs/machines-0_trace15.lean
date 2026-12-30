import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
