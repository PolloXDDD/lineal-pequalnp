import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
