import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
