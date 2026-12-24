import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
