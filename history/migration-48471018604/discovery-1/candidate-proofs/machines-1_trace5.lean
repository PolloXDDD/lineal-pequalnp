import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨6, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨6, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨6, .one, .zero, .stay, .left⟩,
  ⟨6, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨6, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[]]
theorem encoding_match : encode f = [.one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
