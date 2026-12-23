import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
