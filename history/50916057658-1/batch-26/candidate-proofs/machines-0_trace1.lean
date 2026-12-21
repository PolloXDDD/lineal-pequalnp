import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
