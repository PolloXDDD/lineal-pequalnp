import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
