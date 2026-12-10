import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨6, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨6, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨6, .zero, .one, .stay, .right⟩,
  ⟨6, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨6, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(0, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .zero, .zero, .zero] := by decide
theorem trace_match : (final m 2 30 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
