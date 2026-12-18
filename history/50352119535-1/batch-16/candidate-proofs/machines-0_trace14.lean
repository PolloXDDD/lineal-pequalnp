import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
