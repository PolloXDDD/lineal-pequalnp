import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨6, .blank, .blank, .stay, .left⟩,
  ⟨6, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
