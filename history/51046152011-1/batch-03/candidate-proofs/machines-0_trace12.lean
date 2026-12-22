import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
