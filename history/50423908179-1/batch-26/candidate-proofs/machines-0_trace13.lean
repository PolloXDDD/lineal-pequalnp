import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨6, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨6, .blank, .one, .stay, .right⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨6, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨6, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
