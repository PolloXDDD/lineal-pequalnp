import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
