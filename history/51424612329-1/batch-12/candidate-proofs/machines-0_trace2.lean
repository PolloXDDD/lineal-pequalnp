import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
