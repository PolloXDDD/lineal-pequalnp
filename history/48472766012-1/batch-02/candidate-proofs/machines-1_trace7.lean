import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false), (6, true)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .one, .one, .one, .one, .one, .zero, .zero, .one, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
