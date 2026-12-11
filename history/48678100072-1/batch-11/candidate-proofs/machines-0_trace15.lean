import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
