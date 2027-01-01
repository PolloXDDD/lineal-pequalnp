import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
