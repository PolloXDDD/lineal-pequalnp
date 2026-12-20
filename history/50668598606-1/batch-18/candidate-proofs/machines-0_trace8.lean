import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨6, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
