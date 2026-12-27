import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
