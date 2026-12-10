import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨5, [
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
  ⟨0, .zero, .zero, .left, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 0 1 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
