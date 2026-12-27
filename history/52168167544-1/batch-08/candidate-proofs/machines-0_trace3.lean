import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
