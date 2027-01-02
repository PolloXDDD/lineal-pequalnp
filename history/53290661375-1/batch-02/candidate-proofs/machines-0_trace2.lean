import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
