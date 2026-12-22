import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
