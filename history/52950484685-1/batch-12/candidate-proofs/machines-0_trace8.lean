import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
