import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
