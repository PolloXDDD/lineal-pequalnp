import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
