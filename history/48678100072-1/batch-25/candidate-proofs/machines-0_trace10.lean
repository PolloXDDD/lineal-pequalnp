import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
