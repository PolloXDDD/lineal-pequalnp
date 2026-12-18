import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨6, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨6, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨6, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨6, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
