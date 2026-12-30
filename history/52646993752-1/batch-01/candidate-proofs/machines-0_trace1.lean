import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
