import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
