import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
