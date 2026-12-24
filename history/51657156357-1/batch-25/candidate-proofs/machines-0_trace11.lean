import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
