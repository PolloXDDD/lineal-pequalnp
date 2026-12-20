import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
