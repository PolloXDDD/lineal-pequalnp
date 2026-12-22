import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
