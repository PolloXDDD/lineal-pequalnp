import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
