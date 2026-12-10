import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨3, [
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
