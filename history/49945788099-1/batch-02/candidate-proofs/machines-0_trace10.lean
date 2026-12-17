import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
