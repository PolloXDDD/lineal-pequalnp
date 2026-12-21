import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
