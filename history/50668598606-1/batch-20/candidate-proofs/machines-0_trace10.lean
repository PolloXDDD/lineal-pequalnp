import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
