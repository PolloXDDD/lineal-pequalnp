import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
