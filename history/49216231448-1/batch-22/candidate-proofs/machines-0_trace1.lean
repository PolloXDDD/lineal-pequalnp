import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨6, .zero, .blank, .left, .right⟩,
  ⟨6, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨6, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
