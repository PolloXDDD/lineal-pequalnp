import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨6, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
