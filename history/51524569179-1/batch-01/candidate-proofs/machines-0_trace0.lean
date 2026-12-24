import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .one, .stay, .stay⟩,
  ⟨6, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨6, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
