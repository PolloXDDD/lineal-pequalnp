import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
