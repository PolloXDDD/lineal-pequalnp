import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
