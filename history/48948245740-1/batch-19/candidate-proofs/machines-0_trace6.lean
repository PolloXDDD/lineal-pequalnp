import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
