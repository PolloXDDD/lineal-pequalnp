import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨6, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
