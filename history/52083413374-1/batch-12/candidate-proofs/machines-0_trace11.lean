import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
