import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
