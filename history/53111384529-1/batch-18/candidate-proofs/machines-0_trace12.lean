import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
