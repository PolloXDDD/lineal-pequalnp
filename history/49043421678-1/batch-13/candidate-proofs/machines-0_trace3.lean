import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
