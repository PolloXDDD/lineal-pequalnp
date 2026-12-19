import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
