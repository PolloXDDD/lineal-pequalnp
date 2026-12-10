import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨4, [
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state ≥ 2 := by decide
#print axioms encoding_match
#print axioms trace_match
