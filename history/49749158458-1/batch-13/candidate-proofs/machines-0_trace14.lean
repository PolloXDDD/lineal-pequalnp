import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
