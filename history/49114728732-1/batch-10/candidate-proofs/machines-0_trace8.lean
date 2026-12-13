import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
