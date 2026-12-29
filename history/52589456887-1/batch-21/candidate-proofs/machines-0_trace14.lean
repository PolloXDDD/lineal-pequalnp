import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
