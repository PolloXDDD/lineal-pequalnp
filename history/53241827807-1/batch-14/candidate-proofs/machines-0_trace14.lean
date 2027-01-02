import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
