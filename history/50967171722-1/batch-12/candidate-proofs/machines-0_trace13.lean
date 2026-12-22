import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨6, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
