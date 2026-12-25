import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
