import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨6, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨6, .one, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨6, .one, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
