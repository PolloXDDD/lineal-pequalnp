import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
