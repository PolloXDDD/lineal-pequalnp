import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .zero, .left, .left⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨6, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
