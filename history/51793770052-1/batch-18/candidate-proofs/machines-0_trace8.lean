import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
