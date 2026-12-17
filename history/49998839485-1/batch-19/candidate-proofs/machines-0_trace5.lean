import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
