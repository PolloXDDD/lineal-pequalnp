import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
