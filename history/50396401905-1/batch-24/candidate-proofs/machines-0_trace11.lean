import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
