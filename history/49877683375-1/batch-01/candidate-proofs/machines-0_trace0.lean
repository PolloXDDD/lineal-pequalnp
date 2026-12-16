import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
