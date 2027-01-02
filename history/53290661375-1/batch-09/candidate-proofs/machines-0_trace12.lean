import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
