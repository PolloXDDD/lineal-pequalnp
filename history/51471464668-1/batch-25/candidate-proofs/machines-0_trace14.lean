import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
