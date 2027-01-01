import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
