import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
