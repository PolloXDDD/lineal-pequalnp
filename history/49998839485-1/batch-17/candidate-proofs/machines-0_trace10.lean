import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
