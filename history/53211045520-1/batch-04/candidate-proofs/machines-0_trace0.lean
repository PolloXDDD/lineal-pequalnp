import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
