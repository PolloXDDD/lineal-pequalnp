import Omega.Machine
open Omega
set_option maxHeartbeats 400000
set_option maxRecDepth 1024
def m : Machine := ⟨4, [
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩]⟩
def f : Formula := []
theorem encoding_match : encode f = [.zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
