import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
