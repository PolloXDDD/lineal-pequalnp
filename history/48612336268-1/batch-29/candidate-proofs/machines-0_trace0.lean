import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .one, .blank, .right, .stay⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨6, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
