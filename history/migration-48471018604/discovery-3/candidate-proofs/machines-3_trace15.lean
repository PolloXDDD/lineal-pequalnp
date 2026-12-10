import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
