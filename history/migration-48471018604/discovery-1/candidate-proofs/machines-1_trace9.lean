import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[]]
theorem encoding_match : encode f = [.one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 1 := by decide
#print axioms encoding_match
#print axioms trace_match
