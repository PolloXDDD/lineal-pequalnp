import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨6, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨6, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .one, .left, .stay⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨6, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨6, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
