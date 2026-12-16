import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
