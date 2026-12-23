import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨6, .one, .zero, .left, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨6, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨6, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
