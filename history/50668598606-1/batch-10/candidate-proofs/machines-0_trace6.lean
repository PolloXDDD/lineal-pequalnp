import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
