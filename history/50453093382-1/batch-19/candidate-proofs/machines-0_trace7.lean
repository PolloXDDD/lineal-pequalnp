import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
