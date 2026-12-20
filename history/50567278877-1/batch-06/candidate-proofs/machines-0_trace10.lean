import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
