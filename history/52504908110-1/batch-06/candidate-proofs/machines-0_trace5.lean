import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
