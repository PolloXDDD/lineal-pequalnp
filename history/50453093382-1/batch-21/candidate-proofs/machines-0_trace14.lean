import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
