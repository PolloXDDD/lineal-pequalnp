import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
  ⟨6, .one, .one, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨6, .zero, .zero, .right, .left⟩,
  ⟨6, .one, .zero, .right, .stay⟩,
  ⟨6, .zero, .one, .left, .right⟩,
  ⟨6, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨6, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨6, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨6, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩]⟩
def f : Formula := [[]]
theorem encoding_match : encode f = [.one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
