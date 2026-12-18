import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
