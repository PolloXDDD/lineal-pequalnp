import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
