import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
