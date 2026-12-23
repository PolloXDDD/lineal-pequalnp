import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
