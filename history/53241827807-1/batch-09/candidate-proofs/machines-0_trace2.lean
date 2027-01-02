import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
