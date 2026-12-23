import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
