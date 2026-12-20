import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
