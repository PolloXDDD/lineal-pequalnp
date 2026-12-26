import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
