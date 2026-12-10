import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[]]
theorem encoding_match : encode f = [.one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
