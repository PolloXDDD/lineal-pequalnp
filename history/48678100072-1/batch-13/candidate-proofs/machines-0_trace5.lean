import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
