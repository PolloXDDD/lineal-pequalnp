import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
