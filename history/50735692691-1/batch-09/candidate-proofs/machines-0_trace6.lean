import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
