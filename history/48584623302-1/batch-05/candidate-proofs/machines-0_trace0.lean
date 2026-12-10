import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
