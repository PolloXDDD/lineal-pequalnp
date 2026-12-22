import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
