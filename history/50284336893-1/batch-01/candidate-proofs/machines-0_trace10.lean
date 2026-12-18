import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
