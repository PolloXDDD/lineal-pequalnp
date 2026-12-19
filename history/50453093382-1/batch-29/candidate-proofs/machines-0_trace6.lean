import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨6, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
