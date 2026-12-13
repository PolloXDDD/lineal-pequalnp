import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
