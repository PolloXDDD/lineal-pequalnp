import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨4, [
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 0 0 f).state ≥ 2 := by decide
#print axioms encoding_match
#print axioms trace_match
