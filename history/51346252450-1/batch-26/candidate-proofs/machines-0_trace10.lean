import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
