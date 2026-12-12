import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
