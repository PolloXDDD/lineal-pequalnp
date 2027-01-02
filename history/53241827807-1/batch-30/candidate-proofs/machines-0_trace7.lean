import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
