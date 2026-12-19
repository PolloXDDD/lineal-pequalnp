import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
