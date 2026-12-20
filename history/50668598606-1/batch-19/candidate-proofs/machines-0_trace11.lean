import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
