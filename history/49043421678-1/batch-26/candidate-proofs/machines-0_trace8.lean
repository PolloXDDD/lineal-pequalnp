import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
