import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
