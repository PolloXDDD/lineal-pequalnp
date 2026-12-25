import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
