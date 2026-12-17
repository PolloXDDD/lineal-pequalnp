import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
