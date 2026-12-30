import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
