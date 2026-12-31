import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
